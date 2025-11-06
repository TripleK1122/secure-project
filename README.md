# 🔒 Secure Project — AWS Multi-Environment SCP Automation

This project automates the management of **AWS Service Control Policies (SCPs)** for multiple environments (`dev` and `prod`) using **Terraform** and **GitHub Actions** with **OIDC authentication** — no long-term credentials required.

---

## 🚀 Features

- ✅ Secure GitHub Actions → AWS authentication via **OpenID Connect**
- 🏗️ Terraform IaC structure for **multi-environment SCP management**
- 🔁 Fully automated **validate & plan** pipeline on each push
- 🧩 Modularized code: reusable SCP policy modules
- 💬 Clear environment separation (`dev` and `prod` workspaces)
- 🛡️ No stored AWS secrets – uses temporary OIDC tokens

---

## 🧰 Tech Stack

| Tool / Service | Purpose |
|----------------|----------|
| **Terraform** | Infrastructure as Code |
| **AWS Organizations** | Centralized management of SCP policies |
| **GitHub Actions** | CI/CD pipeline automation |
| **OIDC (OpenID Connect)** | Secure authentication without static credentials |
| **IAM Role** | Assumed by GitHub workflows |
| **S3 + IAM + Tags** | Supporting resources for Terraform state and IAM references |

---

## 🪜 Workflow Overview

| Stage | Description |
|-------|--------------|
| **Checkout** | Pulls code from the repository |
| **Setup Terraform** | Installs Terraform 1.9.8 |
| **AWS OIDC Auth** | Uses GitHub’s `configure-aws-credentials@v4` action with role assumption |
| **Init + Validate** | Initializes Terraform in `env/management` |
| **Plan (DEV & PROD)** | Runs `terraform plan` for each environment |

---

## 🔐 AWS IAM Setup Summary

**Identity Provider (OIDC):**
token.actions.githubusercontent.com
Audience: sts.amazonaws.com
 
**IAM Role:** `GitHubOIDC`  
Trust relationship allows only this repo:
"token.actions.githubusercontent.com:sub": "repo:TripleK1122/secure-project:*"


**Inline Policy** grants least-privileged access to:
- AWS Organizations (SCP, OU, Describe, List, Attach)
- Tagging API
- S3 + IAM read operations

---

## 🧪 Run Workflow

The workflow runs automatically:
- on every **push to main**
- and on **pull_request**

You can also manually trigger re-runs in **Actions → Terraform Multi-Env Validation**.

---

## 🧩 Next Steps

- [ ] Add manual approval for `terraform apply`
- [ ] Add Slack / GitHub summary notifications
- [ ] Add `terraform fmt` and `terraform validate` lint steps
- [ ] Extend with `Stage` and `QA` environments
