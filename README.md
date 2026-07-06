# DevOps Infrastructure Layout & Database Engineering Assignment

This repository implements multi-environment cloud networking architecture maps via Modular Terraform alongside local database testing workloads leveraging Docker Compose.

---

## 🛠️ Infrastructure Operations (Terraform)

### Local Validation Check
Ensure configuration logic conforms to standards without deploying live AWS resources:

```bash
cd infra/envs/dev
terraform init
terraform fmt -check
terraform validate
terraform plan -refresh=false
