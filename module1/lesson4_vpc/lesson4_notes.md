# Lesson 4 Notes — VPC

## How I put each EC2 in a different public subnet

Built my VPC (10.176.0.0/16) in us-east-1 with three public subnets: public-a (10.176.1.0/24) in us-east-1a, public-b (10.176.2.0/24) in us-east-1b, and public-c (10.176.3.0/24) in us-east-1c. I launched each instance from my launch template, but changed the network settings to point at my new VPC. On the launch screen there was no VPC field, because picking the subnet also picks the VPC and the Availability Zone. I chose public-a for the first instance, public-b for the second, and public-c for the third. I also had to pick my security group (seir-web-sg-JasonN), which only showed up because I created it in my VPC instead of the default one. Each instance got a public IP because I turned on auto-assign public IPv4 for the public subnets, and it could be reached from the internet because public-rt routes 0.0.0.0/0 to my Internet Gateway. The private IPs prove each instance landed in the right subnet: 10.176.1.120 is in public-a, 10.176.2.17 is in public-b, and 10.176.3.213 is in public-c, all in the same VPC (vpc-0736f4b9db092af47).
Before launching, I turned on DNS hostnames (Your VPCs → Actions → Edit VPC settings), because without it the instances get no Public IPv4 DNS name and the page couldn't be opened.
Nothing major went wrong in the Section 5 build, likely because I had the whole network architected in my network_architecture file before I touched the console, so every subnet, AZ and route was already decided.

## BAM (extra credit)

### BAM_7.1 — check_my_vpc.py
- Instance: i-06347a2cad2cf7d73 (boot 2026-11-28 20:39:39 UTC)
- Screenshot: BAM_7.1.jpg (PLAN OK for my 10.176.0.0/16 plan)
- Comparison with my hand math: the script agreed with everything I worked out. Each /24 has 256 total and 251 AWS-usable addresses (256 − 5), the usable range runs from .4 to .254 because AWS reserves .0–.3 and the last address, and every mask is 255.255.255.0. Total AWS-usable across all 9 subnets is 2,259 (9 × 251).
- Deliberate break: I changed private1-a to 10.176.1.0/24 in a copy of the script, and it reported:
  `public-a 10.176.1.0/24 OVERLAPS private1-a 10.176.1.0/24`

### BAM_7.2 — Plan the build in Jira
**Space:** SEIR-Net_JasonN — **Key:** SNJ
Screenshots: BAM_7.2a.jpg (backlog), BAM_7.2b.jpg (SNJ-10 subnet task)

| Key | Type | Summary | Story points |
|-----|------|---------|--------------|
| SNJ-1 | Epic | Build us-east-1 VPC (10.176.0.0/16) | — |
| SNJ-2 | Story | As the public tier, I need 3 public subnets in 3 AZs so web servers and a future load balancer can reach the internet | 3 |
| SNJ-3 | Story | As the application tier, I need 3 private subnets in 3 AZs so the app survives an AZ outage | 3 |
| SNJ-4 | Story | As the database tier, I need 3 private subnets in 3 AZs so Aurora stays isolated and highly available | 3 |
| SNJ-5 | Task | [Shared] VPC seir-vpc-JasonN — 10.176.0.0/16 — us-east-1 | 2 |
| SNJ-6 | Task | [Shared] Internet Gateway seir-igw-JasonN | 1 |
| SNJ-7 | Task | [Public] Route table public-rt | 2 |
| SNJ-8 | Task | [Private1] Route table private1-rt | 1 |
| SNJ-9 | Task | [Private2] Route table private2-rt | 1 |
| SNJ-10 | Task | [Public] Subnet public-a — 10.176.1.0/24 — us-east-1a | 1 |
| SNJ-11 | Task | [Public] Subnet public-b — 10.176.2.0/24 — us-east-1b | 1 |
| SNJ-12 | Task | [Public] Subnet public-c — 10.176.3.0/24 — us-east-1c | 1 |
| SNJ-13 | Task | [Private1] Subnet private1-a — 10.176.11.0/24 — us-east-1a | 1 |
| SNJ-14 | Task | [Private1] Subnet private1-b — 10.176.12.0/24 — us-east-1b | 1 |
| SNJ-15 | Task | [Private1] Subnet private1-c — 10.176.13.0/24 — us-east-1c | 1 |
| SNJ-16 | Task | [Private2] Subnet private2-a — 10.176.21.0/24 — us-east-1a | 1 |
| SNJ-17 | Task | [Private2] Subnet private2-b — 10.176.22.0/24 — us-east-1b | 1 |
| SNJ-18 | Task | [Private2] Subnet private2-c — 10.176.23.0/24 — us-east-1c | 1 |
| SNJ-19 | Task | CR: Build us-east-1 VPC 10.176.0.0/16 | 2 |
| SNJ-20 | Task | Teardown: no lab VPCs left in my AWS account | 1 |

**Total story points:** 28

### BAM_7.3 — Change request (SNJ-19)
- 7.3a done: SNJ-19, label change-request, blocks SNJ-5
- 7.3b in progress: waiting on classmate approval

### BAM_7.4 — Private subnets and private route tables
- Screenshot: BAM_7.4.jpg (Resource map, 9 subnets, 4 route tables)
- No EC2 instance was used for this step; it was done in the VPC console.
- I created private1-rt and private2-rt and associated each with its three private subnets.
- The private route tables have only the local 10.176.0.0/16 route and no 0.0.0.0/0, so the private subnets can talk inside the VPC but not to the internet. Only public-rt connects to the Internet Gateway.
- Keeping separate tables for Private 1 and Private 2 means the app tier could later get a NAT route while the database tier stays fully isolated.
- Afterward I terminated all instances and deleted the VPC.
- VPC ID: vpc-0736f4b9db092af47
- Deletion order: terminated all instances and waited for Terminated, then used Delete VPC (which also removed the subnets, route tables, IGW and security group), then confirmed no Elastic IPs or Volumes were left. No NAT gateway was created.
- AWS didn't block anything because the instances were terminated before moving on. 
- Nothing was missing or wrong. I validated each step of the way to make sure I was matching my architecture. 

### BAM_7.5 — Teardown ticket (SNJ-20)
- Screenshots: BAM_7.5.jpg (SNJ-20 Done, with due date, label, description and comment), (Your VPCs: only the default TouchAndDie)
- Terminated W7-BAM-JasonN (i-06347a2cad2cf7d73) after BAM_7.6
- Checked each DONE WHEN item on Nov 28, 2026 at 6:00 PM ET: no lab VPCs in us-east-1 (the only region used), no instances, volumes, NAT gateways or Elastic IPs
- Kept the default VPC and the launch template on purpose


### BAM_7.6 — vpc_to_jira.py
- Instance: i-06347a2cad2cf7d73 (boot 2026-11-28 20:39:39 UTC)
- Space: SEIR-NetCode_JasonN — Key: SEIR. Created SEIR-1 (Epic) + SEIR-2 to SEIR-15 (14 Tasks)
- Screenshot: BAM_7.6.jpg
- Same in both: the network facts (CIDR, mask, 256 total, 251 AWS usable, usable range, auto-assign public IP ON), and each ticket is linked to its Epic.
- Script did better: it was fast and consistent (15 tickets in one run, all in the same format) and added the vpc-plan label automatically.
- Hand-typed did better: it had the specifics from my design such as: the AZ (us-east-1a), and the route table name (public-rt).
- I think the hand-typed is more accurate because it matches my design exactly; however, it's also more susceptible to typos.
- Takeaway: the script handles the repetition and formatting well, but it's only as complete as the data you give it. The missing AZ and route table mean build_items needs more detail.
- AZs would go in build_items, in the subnet loop, in both the "summary" and the "description" for each subnet.
- The subnet names already end in a, b or c, so the AZ could come from the name: region + last letter, so public-a becomes us-east-1a.
- Doing that would replace the "Pick the AZ…" line with the real AZ, so the script tickets match my hand-typed ones.
- Every key is saved to vpc-jira-import.json as soon as that ticket is created. If the file already exists, the script refuses to run again, so the same plan can never be imported twice. Also, if the run stops partway, the file shows how far it got. If instead the script saved only at the end and crashed on ticket 9, the file would have no record of tickets 1–8. A rerun would then create duplicates in Jira. Saving after each ticket means the record always matches what's actually in Jira, even after a crash or network error.


### BAM_7.7 — readme.md Steps 0–3
- Screenshot: BAM_7.7.jpg
- Machine: AWS CloudShell in us-east-1 (the CloudShell row of the Step 0 table). No EC2 instance; time proof is whoami && date plus my computer's clock.
- Results: aws-cli/2.41.0, caller identity confirmed (IAM user), GNU bash 5.2.15, and bash -n create_balerica_vpc.sh printed SYNTAX OK. I stopped after Step 3 and did not run the script.
- Problems: My EC2 instance has no IAM role, so aws sts get-caller-identity would fail there. CloudShell has credentials built in, so I used it instead.