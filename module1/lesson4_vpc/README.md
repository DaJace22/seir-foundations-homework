# Lesson 4: VPC — Draw the Map Before You Build the City

**VPC CIDR:** 10.176.0.0/16
**Region:** us-east-1 (AZs: us-east-1a, us-east-1b, us-east-1c)

## EC2 lab in my VPC (Section 5.4)

| Instance | Date (local) | Time zone | AZ | Public subnet (from my design) | Private IPv4 | VPC ID | Instance ID | Public IPv4 DNS | Screenshot | Terminated? |
|----------|--------------|-----------|----|--------------------------------|--------------|--------|-------------|-----------------|------------|-------------|
| A | 2026-11-27 | America/New_York | us-east-1a | public-a (10.176.1.0/24) | 10.176.1.120 | vpc-0736f4b9db092af47 | i-0f374f2b1de20e1b6 | ec2-54-234-157-207.compute-1.amazonaws.com | [public_subnet_a.jpg](screenshots/public_subnet_a.jpg) | Yes |
| B | 2026-11-27 | America/New_York | us-east-1b | public-b (10.176.2.0/24) | 10.176.2.17 | vpc-0736f4b9db092af47 | i-0932a8906e9941a20 | ec2-34-235-129-138.compute-1.amazonaws.com | [public_subnet_b.jpg](screenshots/public_subnet_b.jpg) | Yes |
| C | 2026-11-27 | America/New_York | us-east-1c | public-c (10.176.3.0/24) | 10.176.3.213 | vpc-0736f4b9db092af47 | i-04d3899b261360d5e | ec2-98-93-139-35.compute-1.amazonaws.com | [public_subnet_c.jpg](screenshots/public_subnet_c.jpg) | Yes |

## Evidence table (Section 8)

| Item | File | Done? |
|------|------|-------|
| Bahga section 2.6 | — | Yes |
| `RFC_1918_Explanation.md` | — | Yes |
| Maarek SAA Section 27 | [screenshots/Maarek_Section27_quiz.jpg](screenshots/Maarek_Section27_quiz.jpg) | Yes |
| Subnet Mask - Explained video | — | Yes |
| Professor Messer Network+ 1.6 and 1.7 | — | Yes |
| Network architecture | [network_architecture_JasonN.txt](network_architecture_JasonN.txt) | Yes |
| Class EC2 lab in my VPC: port 80, one per public subnet | [public_subnet_a.jpg](screenshots/public_subnet_a.jpg), [public_subnet_b.jpg](screenshots/public_subnet_b.jpg), [public_subnet_c.jpg](screenshots/public_subnet_c.jpg) | Yes |
| EC2 instance table (Section 5.4) | in this README | Yes |
| Notes: how I put each EC2 in a different subnet | [lesson4_notes.md](lesson4_notes.md) | Yes |
| Cisco Binary Game | [screenshots/binary_game_high_score.jpg](screenshots/binary_game_high_score.jpg) | Yes |
| Subnetting practice (20 questions) | [subnetting_practice_JasonN.txt](subnetting_practice_JasonN.txt) | Yes |

- **My binary game high score:** 9,975 (Level 4)
- **Subnetting practice: how many I got right on the first try (out of 20), and the one that took me longest:** 14 / 20; Q18 (Design under constraints) took the longest
- **My VPC CIDR and region:** 10.176.0.0/16 in us-east-1
- **The hardest part of the design, in 2–3 sentences:** Setting subnet boundaries was hard for me to grasp the concept of blocks needing to
start on a multiple of their size. I also veered off of the recommendation for how
to make the CIDR human legible for differentiating private and public.

## Extra credit evidence table (BAM)

| Item | Requirement | Screenshot | Done? |
|------|-------------|------------|-------|
| BAM_7.1 | `check_my_vpc.py` prints `PLAN OK` for my plan; overlap test in notes | [screenshots/BAM_7.1.jpg](screenshots/BAM_7.1.jpg) | Yes |
| BAM_7.2 | Jira backlog: 1 epic, 1 story per tier, 1 task per resource, all with story points | [screenshots/BAM_7.2a.jpg](screenshots/BAM_7.2a.jpg), [screenshots/BAM_7.2b.jpg](screenshots/BAM_7.2b.jpg) | Yes |
| BAM_7.3 | Change request with seven headings, reviewed and approved by a classmate | [screenshots/BAM_7.3a.jpg](screenshots/BAM_7.3a.jpg), [screenshots/BAM_7.3b.jpg](screenshots/BAM_7.3b.jpg) | In progress |
| BAM_7.4 | Private tiers added to my Section 5 VPC; Resource map shows all 9 subnets; deleted afterwards | [screenshots/BAM_7.4.jpg](screenshots/BAM_7.4.jpg) | Yes |
| BAM_7.5 | Teardown ticket due 12/1, account checked, ticket Done | [screenshots/BAM_7.5.jpg](screenshots/BAM_7.5.jpg) | Yes |
| BAM_7.6 | `vpc_to_jira.py` creates my epic + tasks in `SEIR-NetCode_JasonN`, run once | [screenshots/BAM_7.6.jpg](screenshots/BAM_7.6.jpg) | Yes |
| BAM_7.7 | `readme.md` Steps 0–3: tools checked, `bash -n` passes | [screenshots/BAM_7.7.jpg](screenshots/BAM_7.7.jpg) | Yes |
