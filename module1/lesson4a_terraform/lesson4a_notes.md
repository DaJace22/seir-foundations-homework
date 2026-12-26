# Lesson 4A Notes — Terraform

## What Terraform did
1. terraform init downloads the AWS provider into the .terraform folder. It's a required step.
2. terraform plan compares my code with what's already on AWS. It shows what it will add, change, or destroy.
3. terraform apply makes the changes on AWS. It created aws_vpc.app1, a VPC with 10.32.0.0/16 in eu-west-1 (vpc-050c2fd0b854cf182).
4. In aws_vpc.app1, aws_vpc is the resource type (a VPC from the AWS provider) and app1 is the name I gave it. Together they make the resource's address, which Terraform uses in state and in references like aws_vpc.app1.id.
5. The state file lives locally in terraform.tfstate in my class5 folder, unless we use a backend in an S3 bucket.
6. State must never be deleted: it's Terraform's only record of which real AWS objects belong to my code. Without it, Terraform would try to create everything again while the old resources keep running and billing.
7. What went wrong: I accidentally looked under Subnets for my new VPC instead of under VPCs.

## Mistakes I made
- Looked at the wrong console location (Subnets instead of VPCs).
- Ran Terraform before terraform init in a new folder and got "Missing required provider."
- Created create_s3.tf in class5 instead of class5/bootstrap_state, then moved it.
- Ran cd .. twice and ended up one folder too high.

## Commands I now know by heart
terraform init, fmt, validate, plan, apply, show, output, state list, state show, destroy, and init -migrate-state

## Remote state and the network

### Remote state
Before touching anything, I backed up my local terraform.tfstate to C:\Users\lokey\terraform-state-backups, outside my homework and Git folders.
A separate, small Terraform project (class5/bootstrap_state) created the S3 bucket, with 5 resources: the bucket, versioning, the public access block, encryption, and a class5/ folder marker. It has its own local state.
Why separate: a backend can't use a bucket that doesn't exist yet, and a backend block can't refer to a resource built in the same project. The bucket has to exist before class5 can store state in it.
A-backend.tf points class5 at the bucket, with key class5/terraform.tfstate, region eu-west-1, encrypt = true, and use_lockfile = true. That last one is S3-native state locking, which needs Terraform 1.10 or newer.
terraform init -migrate-state copied my existing state from the local terraform.tfstate file into the S3 object class5/terraform.tfstate instead of rebuilding the VPC. I verified it three ways: head-object returned exit code 0, state list still showed only aws_vpc.app1, and plan -detailed-exitcode returned 0 (no changes).

### The network
Files 2–5 added 17 resources: 6 subnets, 1 IGW, 1 Elastic IP, 1 NAT gateway, 2 route tables and 6 route table associations. That made 18 in state with the VPC.
I saved the plan with -out=network.tfplan and as text before applying.
The Internet Gateway is a two-way door between the VPC and the internet. The public route table sends 0.0.0.0/0 to the IGW, so the public subnets can be reached from the internet.
The NAT gateway sits in a public subnet with an Elastic IP and only allows traffic out. The private route table sends 0.0.0.0/0 to the NAT, so the private subnets can reach the internet but nothing outside can reach them.
The single NAT gateway is in public-eu-west-1a. If eu-west-1a goes down, the private subnets in 1b and 1c lose outbound internet too, because their route points at that one NAT. They can still talk to each other inside the VPC. The fix is one NAT gateway per AZ (BAM_9.2), which costs about three times as much.
The reviewed destroy removed all 18. I confirmed no NAT gateway, no Elastic IP and an empty state list. I destroyed the network because the NAT gateway and Elastic IP bill by the hour.
I kept the S3 bucket and bootstrap_state, because class5's state now lives in that bucket and the next class continues from it. A tiny state file costs fractions of a cent.

## 21 runs
A separate folder (class5_21runs) with files 0–5 only and its own local state, so the runs could never touch the class5 VPC.
Each run: sed changed the name (run01…run21) and the CIDR (10.176.0.0/16 up to 10.196.0.0/16). Then PLAN="tfplan-$(date +%s)", plan -out (18 to add every time), show -no-color to save a .txt, apply the saved plan (no yes needed), the resource map screenshot, and destroy (18 every time).
7 runs a day: Dec 18 (runs 01–07), Dec 19 (08–14), Dec 20 (15–21).
Run 1 took about 15 minutes including setup (4:45–5:00 PM on Dec 18). The last runs took about 5–6 minutes (run 20 was 9:11–9:17 AM on Dec 20). The human steps got faster the most: sed, plan, show, and filing the evidence. Apply and destroy stayed about the same, because they wait on AWS to create and delete the NAT gateway.
At the end, a leftover check showed no Elastic IPs, so nothing was left billing.
Lessons and mistakes: one sed ran in the wrong folder (harmless, since nothing matched); reading the destroy plan confirms you're in the right folder; and saved plans make apply exactly what you reviewed.
Renaming aws_vpc.app1 to aws_vpc.run01 makes Terraform destroy and recreate the VPC, because Terraform identifies a resource by its address. If state says aws_vpc.app1 but the code says aws_vpc.run01, the plan destroys app1 and creates run01, even though only the name changed. A moved block avoids that (BAM_9.1).

## My own VPC (BAM_8.1)
vpc-0e77b2aaac7833766, 10.176.0.0/16, in us-east-1.
The Owner tag was provided by the great TheoWAF in 1-VPC. I built from the class 1-VPC.tf, so Owner = Chewbacca came from that file's tags block, not from default_tags. Terraform shows it under tags in terraform state show aws_vpc.mine.
Terraform only runs at the folder level. So having a separate folder allows you to keep things separate (state files). A destroy in bam8_mine only knows about aws_vpc.mine, so it can't touch aws_vpc.app1 in class5.

## Rename without destroying (BAM_9.1)
Built aws_vpc.mine (vpc-0161c154d7d571d36, 10.176.0.0/16, us-east-1), renamed it to aws_vpc.bam9 in code, and a plain plan showed 1 to add, 1 to destroy ("because aws_vpc.mine is not in configuration"). Adding a moved block (from aws_vpc.mine, to aws_vpc.bam9) changed the plan to "aws_vpc.mine has moved to aws_vpc.bam9" with the same VPC ID and 0 to add, 0 to change, 0 to destroy. Applying it changed only the address in state, not AWS. Then destroy (1 destroyed) and an empty state list.
If the subnets, route tables, and gateways existed, they would all reference the VPC's ID. According to terraform plan, they would need to be destroyed and added back in because they use the old ID (18 to destroy and recreate). Using moved would prevent them from being destroyed and added back. This is in line with the quiz question because it tells Terraform that it's the same object, so nothing is recreated.
terraform graph with just the VPC showed a single node, "aws_vpc.bam9", and no arrows, because nothing depended on it.

## One NAT gateway per AZ (BAM_9.2)
Folder bam9_2_multinat with class5 files 0–5 (no backend, local state). 4-NAT.tf uses count = 3 for the Elastic IPs and NAT gateways, and 5-Route.tf has 3 private route tables (each pointing at the NAT in its own AZ) plus 3 private associations. Plan: 24 to add (1 VPC, 6 subnets, 1 IGW, 3 EIPs, 3 NATs, 1 public and 3 private route tables, 6 associations). Applied at 5:36 PM, Resource map showed nat-0, nat-1, nat-2 and private-0/1/2, then destroy (24 destroyed) at 5:41 PM. The NATs ran about 5 minutes.
The Resource map listed 5 route tables: my 4 plus the VPC's main route table, which AWS creates automatically.
terraform graph showed 16 boxes, because each count resource is drawn once. The arrow from aws_nat_gateway.nat to aws_internet_gateway.igw comes from depends_on (explicit); the rest come from references (implicit).

NAT gateway cost, Europe (Ireland), hourly charge only:
* 1 NAT: $0.048 × 730 = $35.04/month
* 3 NATs: $0.048 × 730 × 3 = $105.12/month (as of 22DEC26)

The extra cost is necessary if you have a system that must always be available. For example, an online store that accepts orders 24/7 vs a dev environment. In the case of an AZ outage, the store would still be accessible to process orders, while a dev environment would lose outbound internet, which is more of an inconvenience. Also, it'll be cheaper for the single NAT for a dev environment rather than paying extra only for accessibility.

The new Regional NAT Gateway is a single VPC level NAT that automatically expands across AZs. It's best for when you don't want any public subnets and may benefit if you need more resiliency for a dev environment because all private subnets in every AZ can route through one NAT ID. That replaces the 3 NATs, 3 EIPs and 3 private route tables in this design.

## Automating the runs (BAM_9.3)
I saved Theo's run_lab.sh in class5_21runs and added a comment in my own words above each section. The feature I added is at the end of the script: after a successful destroy, it appends that run's row to run_log.md. My 21 runs were already done by hand (Dec 18–20), so I repeated runs 01, 02 and 03 with the script on Dec 23. Each one was 18 to add and 18 destroyed, and the state list was empty at the end.

Why the script doesn't use -auto-approve: Not using -auto-approve allows you to confirm the plan changes, such as running in the right region. A plan for the wrong region would still say 18 to add, so the script's check would pass and only a person reading it would catch the mix-up. If there's a failure during the deployment or destroy, you may still be billed, so always confirm.

## Change control and the approval gate (BAM_9.4 and BAM_9.5)
My class network had been applied on Dec 20 without a ticket, so I did both BAMs on one fresh build. terraform plan -out=network.tfplan (18 to add, because state was empty), saved as network-plan-1797982840.txt with show -no-color (no 12-digit numbers in it). tfplan_to_jira.py --dry-run, then --verify (Jira OK, space SNJ), then posted it: SNJ-21, a Task labelled change-request and terraform-plan, with the Week 7 CR headings and the plan .txt attached. My Jira .env lives in Desktop\Theo Class 8, which isn't a Git repo and isn't uploaded.
I added an Approved status (column) to SNJ instead of using Done. Before approval, tf_apply_if_approved.py --check-only stopped: status is "To Do", not "Approved". After I moved SNJ-21 to Approved, the gate showed MATCH (both SHA-256 hashes ab6bf693…), applied the saved plan (18 added) and commented on SNJ-21 with the result, time, user and hash. Then plan -destroy -out=destroy.tfplan (18 to destroy) and apply destroy.tfplan, empty state list. The S3 bucket stays.

Re-plan without a new ticket: The ticket was still Approved, so the status check passed, but the new plan's SHA-256 hash didn't match the attached plan's SHA-256 hash, so the gate stopped. That's a check that prevents the wrong plan from being applied.

Approving my own ticket: It's always best to have a second pair of eyes to make sure everything is correct. In addition, some compliance policies require a separate person to approve changes.

## Variables instead of find-and-replace (BAM_9.6)
Folder bam9_6_vars with class5 files 0–5 (no backend, local state) plus variables.tf, which declares vpc_name and second_octet. I pointed the 7 CIDRs at var.second_octet and the VPC and IGW Name tags at var.vpc_name, and left resource "aws_vpc" "app1" alone.
A: second_octet=300 was rejected with "second_octet must be between 100 and 254."
B: vars-a and 197 built the network (18 added, VPC vpc-05c64a4fb4e850db7, 10.197.0.0/16).
C: a plan with vars-b and 198 on the live network said 16 to add, 1 to change, 16 to destroy. I read it and didn't apply it. The VPC, 6 subnets, NAT gateway, 2 route tables and 6 associations would be replaced, the IGW would be updated in place, and the Elastic IP wouldn't change.
D: destroyed with the same values I built with (18 destroyed), and the state list was empty.
What went wrong: the first sed for the Name tag didn't match, because my file has extra spaces before the = sign. The grep check showed 1 line instead of 2, so I caught it before building.

Why changing cidr_block replaces the VPC but changing Name doesn't: You can't change the original CIDR in a VPC, so it has to be recreated. However, AWS can modify a tag like Name in place, so it doesn't need to be recreated.

Why a resource's address can't be a variable: You can't use a variable for a resource's address because the address is what Terraform uses to map resources in the state file.

What a .tfvars file is, and why never to commit one: That's a file that holds variable values. You never post it because it may have sensitive information (e.g. account ID, password).

## Refactoring the network into a module (BAM_9.7)
Folder bam9_7_module. I built the flat class network first (files 0–5, 18 added, VPC vpc-03dddfb2c47028a60), then moved files 1–5 into modules/network while it was live. The module takes vpc_name and vpc_cidr, and the six subnets come from cidrsubnet(var.vpc_cidr, 8, n). main.tf calls the module with the same values as the live network.
Without moved blocks the plan said 18 to add, 0 to change, 18 to destroy, because every address now starts with module.network. I read it and didn't apply it. With 18 moved blocks in moved.tf, the plan said 0 to add, 0 to change, 0 to destroy. After the apply, state list showed all 18 under module.network. with the same VPC ID. Then destroy (18 destroyed) and an empty state list.
What went wrong: a mkdir lost its first letter when I pasted it, so the next commands ran in class5. I stopped before planning or applying there, and only terraform init ran, which changed nothing.

A server in one of those subnets, if I'd applied the plan without moved blocks: Terraform would see that the addresses in my code don't match the ones in state, so it would attempt to destroy what's deployed. However, since the server isn't in the code, Terraform doesn't know about it, and it would probably leave part of the network still up, since AWS won't destroy a subnet with a server in it.

A second module call (module "network_stage", vpc_name = "stage", 10.199.0.0/16, plan only) would add 18 resources. The network code is written once as a module, so to add stage I only had to call it again in stage.tf with a different vpc_name and vpc_cidr. Using that technique, dev, staging and prod can each call the same module using different parameters. Each environment should have its own state file in S3 (e.g. dev/terraform.tfstate and prod/terraform.tfstate) so you don't risk bringing down multiple environments if you mess up modifying one.
