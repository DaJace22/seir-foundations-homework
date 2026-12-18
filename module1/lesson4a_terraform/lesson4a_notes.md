## What Terraform did
1. terraform init downloads the AWS provider into the .terraform folder. It's a required step.
2. terraform plan compares my code with what's already on AWS. It shows what it will add, change, or destroy.
3. terraform apply makes the changes on AWS. It created aws_vpc.app1, a VPC with 10.32.0.0/16 in eu-west-1 (vpc-050c2fd0b854cf182).
4. The state file lives locally in terraform.tfstate in my class5 folder, unless we use a backend in an S3 bucket.
5. What went wrong: I accidentally looked under Subnets for my new VPC instead of under VPCs.

## Mistakes I made
Looked at the wrong console location.

## Commands I now know by heart
init, validate, plan, apply, destroy, and state list

## BAM_8.1
vpc-0e77b2aaac7833766, 10.176.0.0/16, in us-east-1.
The Owner tag was provided by the great TheoWAF in 1-VPC.
Terraform only runs at the folder level. So having a separate folder allows you to keep things separate (state files). 
