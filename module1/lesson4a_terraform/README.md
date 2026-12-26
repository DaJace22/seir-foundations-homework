# Lesson 4A: Terraform — Weeks 8 and 9

**Week 7 folder (already submitted):** https://github.com/DaJace22/seir-foundations-homework/tree/main/module1/lesson4_vpc

## Terraform build evidence (Section 7.4 — class5: files 0 and 1)

| Date (local) | Time zone | Region | VPC ID | CIDR | Terraform version | AWS provider version | `apply` result | Screenshots |
|--------------|-----------|--------|--------|------|-------------------|----------------------|----------------|-------------|
| 2026-12-17 | America/New_York | eu-west-1 (Europe, Ireland) | vpc-050c2fd0b854cf182 | 10.32.0.0/16 | v1.17.2 | v3.76.1 | Apply complete! Resources: 1 added (rerun: No changes) | [tf_apply.jpg](screenshots/tf_apply.jpg), [tf_vpc_console.jpg](screenshots/tf_vpc_console.jpg) |

## Class 5 lab evidence (Section 8.6)

| Date (local) | Time zone | Bucket name (account number blurred) | State key | VPC ID | NAT gateway ID | Resources added (8.4) | Resources destroyed (8.5) | Screenshots |
|--------------|-----------|--------------------------------------|-----------|--------|----------------|-----------------------|---------------------------|-------------|
| 2026-12-20 | America/New_York | seir-tfstate-XXXXXXXXXXXX-jasonn | class5/terraform.tfstate | vpc-050c2fd0b854cf182 | nat-0ec5b8958d1ce240c | 17 | 18 | [tf_bootstrap.jpg](screenshots/tf_bootstrap.jpg), [tf_migrate.jpg](screenshots/tf_migrate.jpg), [tf_network_apply.jpg](screenshots/tf_network_apply.jpg), [tf_network_console.jpg](screenshots/tf_network_console.jpg), [tf_destroy.jpg](screenshots/tf_destroy.jpg) |

**Screenshot notes:** `tf_migrate.jpg`, `tf_bootstrap.jpg`, and `tf_destroy.jpg` are each two screenshots stacked into one image, using lines recovered from my terminal history. `tf_migrate.jpg`, `tf_network_apply.jpg`, and `tf_destroy.jpg` show my computer's clock but not a `whoami && date` line, and `tf_network_apply.jpg` shows only the `vpc_id` and `vpc_cidr` outputs because I didn't uncomment the subnet and IGW outputs before applying.

## 21 deployments (Section 10.5)

| Run | Date (local) | Terraform resource | `Name` tag | VPC CIDR | Plan file | Plan says | Destroyed? | Screenshot |
|-----|--------------|--------------------|------------|----------|-----------|-----------|------------|------------|
| 01 | 2026-12-18 | `aws_vpc.run01` | run01 | 10.176.0.0/16 | [`tfplan-1797630386.txt`](runs/run01/tfplan-1797630386.txt) | 18 to add | Yes — 18 destroyed | [`runs/run01/run01_resource_map.jpg`](runs/run01/run01_resource_map.jpg) |
| 02 | 2026-12-18 | `aws_vpc.run02` | run02 | 10.177.0.0/16 | [`tfplan-1797631386.txt`](runs/run02/tfplan-1797631386.txt) | 18 to add | Yes — 18 destroyed | [`runs/run02/run02_resource_map.jpg`](runs/run02/run02_resource_map.jpg) |
| 03 | 2026-12-18 | `aws_vpc.run03` | run03 | 10.178.0.0/16 | [`tfplan-1797632203.txt`](runs/run03/tfplan-1797632203.txt) | 18 to add | Yes — 18 destroyed | [`runs/run03/run03_resource_map.jpg`](runs/run03/run03_resource_map.jpg) |
| 04 | 2026-12-18 | `aws_vpc.run04` | run04 | 10.179.0.0/16 | [`tfplan-1797632730.txt`](runs/run04/tfplan-1797632730.txt) | 18 to add | Yes — 18 destroyed | [`runs/run04/run04_resource_map.jpg`](runs/run04/run04_resource_map.jpg) |
| 05 | 2026-12-18 | `aws_vpc.run05` | run05 | 10.180.0.0/16 | [`tfplan-1797633962.txt`](runs/run05/tfplan-1797633962.txt) | 18 to add | Yes — 18 destroyed | [`runs/run05/run05_resource_map.jpg`](runs/run05/run05_resource_map.jpg) |
| 06 | 2026-12-18 | `aws_vpc.run06` | run06 | 10.181.0.0/16 | [`tfplan-1797634548.txt`](runs/run06/tfplan-1797634548.txt) | 18 to add | Yes — 18 destroyed | [`runs/run06/run06_resource_map.jpg`](runs/run06/run06_resource_map.jpg) |
| 07 | 2026-12-18 | `aws_vpc.run07` | run07 | 10.182.0.0/16 | [`tfplan-1797635010.txt`](runs/run07/tfplan-1797635010.txt) | 18 to add | Yes — 18 destroyed | [`runs/run07/run07_resource_map.jpg`](runs/run07/run07_resource_map.jpg) |
| 08 | 2026-12-19 | `aws_vpc.run08` | run08 | 10.183.0.0/16 | [`tfplan-1797718814.txt`](runs/run08/tfplan-1797718814.txt) | 18 to add | Yes — 18 destroyed | [`runs/run08/run08_resource_map.jpg`](runs/run08/run08_resource_map.jpg) |
| 09 | 2026-12-19 | `aws_vpc.run09` | run09 | 10.184.0.0/16 | [`tfplan-1797719377.txt`](runs/run09/tfplan-1797719377.txt) | 18 to add | Yes — 18 destroyed | [`runs/run09/run09_resource_map.jpg`](runs/run09/run09_resource_map.jpg) |
| 10 | 2026-12-19 | `aws_vpc.run10` | run10 | 10.185.0.0/16 | [`tfplan-1797719794.txt`](runs/run10/tfplan-1797719794.txt) | 18 to add | Yes — 18 destroyed | [`runs/run10/run10_resource_map.jpg`](runs/run10/run10_resource_map.jpg) |
| 11 | 2026-12-19 | `aws_vpc.run11` | run11 | 10.186.0.0/16 | [`tfplan-1797720270.txt`](runs/run11/tfplan-1797720270.txt) | 18 to add | Yes — 18 destroyed | [`runs/run11/run11_resource_map.jpg`](runs/run11/run11_resource_map.jpg) |
| 12 | 2026-12-19 | `aws_vpc.run12` | run12 | 10.187.0.0/16 | [`tfplan-1797720780.txt`](runs/run12/tfplan-1797720780.txt) | 18 to add | Yes — 18 destroyed | [`runs/run12/run12_resource_map.jpg`](runs/run12/run12_resource_map.jpg) |
| 13 | 2026-12-19 | `aws_vpc.run13` | run13 | 10.188.0.0/16 | [`tfplan-1797721245.txt`](runs/run13/tfplan-1797721245.txt) | 18 to add | Yes — 18 destroyed | [`runs/run13/run13_resource_map.jpg`](runs/run13/run13_resource_map.jpg) |
| 14 | 2026-12-19 | `aws_vpc.run14` | run14 | 10.189.0.0/16 | [`tfplan-1797721650.txt`](runs/run14/tfplan-1797721650.txt) | 18 to add | Yes — 18 destroyed | [`runs/run14/run14_resource_map.jpg`](runs/run14/run14_resource_map.jpg) |
| 15 | 2026-12-20 | `aws_vpc.run15` | run15 | 10.190.0.0/16 | [`tfplan-1797773381.txt`](runs/run15/tfplan-1797773381.txt) | 18 to add | Yes — 18 destroyed | [`runs/run15/run15_resource_map.jpg`](runs/run15/run15_resource_map.jpg) |
| 16 | 2026-12-20 | `aws_vpc.run16` | run16 | 10.191.0.0/16 | [`tfplan-1797773853.txt`](runs/run16/tfplan-1797773853.txt) | 18 to add | Yes — 18 destroyed | [`runs/run16/run16_resource_map.jpg`](runs/run16/run16_resource_map.jpg) |
| 17 | 2026-12-20 | `aws_vpc.run17` | run17 | 10.192.0.0/16 | [`tfplan-1797774242.txt`](runs/run17/tfplan-1797774242.txt) | 18 to add | Yes — 18 destroyed | [`runs/run17/run17_resource_map.jpg`](runs/run17/run17_resource_map.jpg) |
| 18 | 2026-12-20 | `aws_vpc.run18` | run18 | 10.193.0.0/16 | [`tfplan-1797774614.txt`](runs/run18/tfplan-1797774614.txt) | 18 to add | Yes — 18 destroyed | [`runs/run18/run18_resource_map.jpg`](runs/run18/run18_resource_map.jpg) |
| 19 | 2026-12-20 | `aws_vpc.run19` | run19 | 10.194.0.0/16 | [`tfplan-1797775387.txt`](runs/run19/tfplan-1797775387.txt) | 18 to add | Yes — 18 destroyed | [`runs/run19/run19_resource_map.jpg`](runs/run19/run19_resource_map.jpg) |
| 20 | 2026-12-20 | `aws_vpc.run20` | run20 | 10.195.0.0/16 | [`tfplan-1797775911.txt`](runs/run20/tfplan-1797775911.txt) | 18 to add | Yes — 18 destroyed | [`runs/run20/run20_resource_map.jpg`](runs/run20/run20_resource_map.jpg) |
| 21 | 2026-12-20 | `aws_vpc.run21` | run21 | 10.196.0.0/16 | [`tfplan-1797776308.txt`](runs/run21/tfplan-1797776308.txt) | 18 to add | Yes — 18 destroyed | [`runs/run21/run21_resource_map.jpg`](runs/run21/run21_resource_map.jpg) |

## Evidence table (Section 12)

| Item | File | Done? |
|------|------|-------|
| Maarek SAA — Section 12 (Amazon S3 Introduction) quiz completed | [screenshots/Maarek_Section12_quiz.jpg](screenshots/Maarek_Section12_quiz.jpg) | Yes |
| Maarek SAA — Section 13 (Advanced Amazon S3) quiz completed | [screenshots/Maarek_Section13_quiz.jpg](screenshots/Maarek_Section13_quiz.jpg) | Yes |
| Udemy — Terraform certification course, Sections 3–4 | [screenshots/Udemy_TFCert_Sections3-4.jpg](screenshots/Udemy_TFCert_Sections3-4.jpg) | Yes |
| Udemy — AWS Terraform course, Section 2 (videos 10–16) and Section 3 | [screenshots/Udemy_AWSTF_Sections2-3.jpg](screenshots/Udemy_AWSTF_Sections2-3.jpg) | Yes |
| Week 7 — everything, including BAM_7.1–7.7 | [../lesson4_vpc/](../lesson4_vpc/) | Yes |
| Terraform prerequisite check — every check passing | [screenshots/tf_prereq_check.jpg](screenshots/tf_prereq_check.jpg) | Yes |
| Terraform build — apply, state list, state show | [screenshots/tf_apply.jpg](screenshots/tf_apply.jpg) | Yes |
| VPC `app1` in the console, `eu-west-1` | [screenshots/tf_vpc_console.jpg](screenshots/tf_vpc_console.jpg) | Yes |
| Terraform build evidence table (Section 7.4) | in this README | Yes |
| Notes: What Terraform did | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| Class 5 lab — S3 bucket bootstrapped | [screenshots/tf_bootstrap.jpg](screenshots/tf_bootstrap.jpg) | Yes |
| Class 5 lab — state migrated to S3, exit code 0 | [screenshots/tf_migrate.jpg](screenshots/tf_migrate.jpg) | Yes |
| Class 5 lab — files 2–5 applied, 18 resources | [screenshots/tf_network_apply.jpg](screenshots/tf_network_apply.jpg), [screenshots/tf_network_console.jpg](screenshots/tf_network_console.jpg) | Yes |
| Class 5 lab — network destroyed with a reviewed plan | [screenshots/tf_destroy.jpg](screenshots/tf_destroy.jpg) | Yes |
| Class 5 lab evidence table (Section 8.6) | in this README | Yes |
| Notes: Remote state and the network | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| 21 deployments — resource map + plan text for each run | [runs/](runs/) (run01 … run21) | Yes |
| 21 deployments evidence table (Section 10.5) | in this README | Yes |
| Notes: 21 runs | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| Terraform interview quiz (12 questions, collaborative — names and sources on every answer) | [terraform_interview_JasonN.txt](terraform_interview_JasonN.txt) | Yes |
| **BAM_8.1** — my own VPC built, checked, and destroyed | [screenshots/BAM_8.1.jpg](screenshots/BAM_8.1.jpg) | Yes |
| Notes: My own VPC (BAM_8.1) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.1** — rename a resource without destroying it (`moved` block) | [screenshots/BAM_9.1.jpg](screenshots/BAM_9.1.jpg) | Yes |
| Notes: BAM_9.1 answer (17 resources, quiz Q6) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.2** — one NAT gateway per AZ (Resource map) | [screenshots/BAM_9.2.jpg](screenshots/BAM_9.2.jpg) | Yes |
| **BAM_9.2** — destroy (24 destroyed) | [screenshots/BAM_9.2_destroy.jpg](screenshots/BAM_9.2_destroy.jpg) | Yes |
| Notes: BAM_9.2 NAT cost math, when it's worth it, Regional NAT Gateway | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.3** — one full scripted run (run 01): prompt, apply, destroy, new `run_log.md` row | [screenshots/BAM_9.3.jpg](screenshots/BAM_9.3.jpg) | Yes |
| BAM_9.3 — `run_lab.sh` with my comments and my `run_log.md` feature | [bam9/run_lab.sh](bam9/run_lab.sh) | Yes |
| BAM_9.3 — log of the 3 scripted runs, written by the script | [run_log.md](run_log.md) | Yes |
| Notes: BAM_9.3 (why the script doesn't use `-auto-approve`) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.4** — change control ticket SNJ-21 (plan posted by code, plan .txt attached) | [screenshots/BAM_9.4.jpg](screenshots/BAM_9.4.jpg) | Yes |
| BAM_9.4 — the plan text attached to SNJ-21 | [change_control/network-plan-1797982840.txt](change_control/network-plan-1797982840.txt) | Yes |
| **BAM_9.5** — approval gate: STOP before approval, then MATCH and apply | [screenshots/BAM_9.5.jpg](screenshots/BAM_9.5.jpg) | Yes |
| **BAM_9.5** — SNJ-21 in Approved with the script's comment | [screenshots/BAM_9.5_jira.jpg](screenshots/BAM_9.5_jira.jpg) | Yes |
| Notes: BAM_9.5 (re-plan without a new ticket, why not approve your own change) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.6** — variables: validation error, replacement plan (read, not applied), 18 destroyed | [screenshots/BAM_9.6.jpg](screenshots/BAM_9.6.jpg) | Yes |
| BAM_9.6 — my `.tf` files with `variables.tf` | [bam9/bam9_6_vars/](bam9/bam9_6_vars/) | Yes |
| Notes: BAM_9.6 (forced replacement, resource addresses, `.tfvars`) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |
| **BAM_9.7** — network refactored into a module: `0 to add, 0 to change, 0 to destroy`, state under `module.network.` | [screenshots/BAM_9.7.jpg](screenshots/BAM_9.7.jpg) | Yes |
| **BAM_9.7** — destroy (18 destroyed) | [screenshots/BAM_9.7_destroy.jpg](screenshots/BAM_9.7_destroy.jpg) | Yes |
| BAM_9.7 — my module code (root and `modules/network/`) | [bam9/bam9_7_module/](bam9/bam9_7_module/) | Yes |
| Notes: BAM_9.7 (plan without `moved` blocks, second module call, state per environment) | [lesson4a_notes.md](lesson4a_notes.md) | Yes |

BAM_9.7 note: `BAM_9.7.jpg` is two screenshots stacked into one image: the plan (9:56 AM), then the apply and `state list` (9:59 AM).

BAM_9.6 note: `BAM_9.6.jpg` is three screenshots stacked into one image. For the replacement plan I filtered the output with `grep`, because the full plan is long and shows my AWS account number. That plan was never applied.

BAM_9.4/9.5 note: my class network had been applied on Dec 20 without a ticket, so I posted a fresh plan as SNJ-21 (Dec 22, 6:45 PM), applied it only through the approval gate (6:52 PM), and destroyed it with a reviewed destroy plan (18 destroyed). The plan says 18 to add, not 17, because my state was empty after the Dec 20 destroy, so the VPC was built too. I added an Approved status to SNJ rather than using Done.

BAM_9.3 note: I had already done all 21 runs by hand (Dec 18–20), so I repeated runs 01, 02 and 03 with `run_lab.sh` on Dec 23. The 21-run table above still shows my original runs. `BAM_9.3.jpg` is three screenshots of run 01 stacked into one image.

BAM_9.2 screenshot note: the Resource map shows Route tables (5). Four are mine (public, private-0, private-1, private-2). The fifth (rtb-0c8930051b3ddf147) is the VPC's main route table, which AWS creates with every VPC; Terraform didn't create it, so it isn't one of the 24.

BAM_9.1 screenshot note: I didn't capture `terraform state list` showing `aws_vpc.bam9` after the apply. The destroy line `aws_vpc.bam9: Destroying... [id=vpc-0161c154d7d571d36]` shows that state held the new address with the same VPC ID the VPC was built with.

- **Link to my Week 7 folder on GitHub:** https://github.com/DaJace22/seir-foundations-homework/tree/main/module1/lesson4_vpc
- **Week 7 and Week 8 items I finished this week:** Week 8 prerequisite check, class5 build (files 0 and 1), Week 8 notes, and BAM_8.1 (all posted Dec 17). Week 7 was already submitted; this week I only updated the BAM_7.5 ticket.
- **BAM_7.5:** teardown ticket SNJ-20 due date updated to Dec 22, 2026.
- **My change control ticket key (BAM_9.4, extra credit):** SNJ-21
- **Did the prerequisite script pass on the first try? If not, what did you fix?** Yes, every check passed on the first run. I only fixed a Git Bash paste issue (bracketed-paste markers) with a `~/.inputrc` setting.
- **My class VPC ID (`app1`) from Terraform:** vpc-050c2fd0b854cf182
- **Confirmation that the class network (and its NAT gateway) is destroyed, and my S3 state bucket is kept:** Yes. The reviewed destroy removed 18 resources on Dec 20. I rebuilt the network on Dec 22 for BAM_9.4 and 9.5 and destroyed it the same day (18 destroyed). The BAM_9.1, 9.2, 9.3, 9.6 and 9.7 builds are destroyed too. No NAT gateway or Elastic IP is left in eu-west-1, the state list is empty, and my S3 state bucket and `bootstrap_state` are kept.
- **My practice VPC's CIDR (BAM_8.1), and confirmation that it's destroyed:** 10.176.0.0/16 — destroyed (1 destroyed, empty state list).
