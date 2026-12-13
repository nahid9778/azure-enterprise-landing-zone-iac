# Azure Enterprise Landing Zone & IaC

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.8-623CE4?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Landing_Zone-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)

Modular **Azure Enterprise Landing Zone** (`modules/`, `environments/dev|uat|prod`, `networking/`, `security/`, `governance/`) featuring Hub-Spoke, Azure Firewall, Bastion, NSG/UDR, Private Endpoints, Key Vault, RBAC, Azure Policy, Monitoring, and Backup.

```mermaid
flowchart TB
    HUB["Hub VNet\n(Azure Firewall + Bastion)"] --> DEV["Spoke: DEV"]
    HUB --> UAT["Spoke: UAT"]
    HUB --> PROD["Spoke: PROD (Private Endpoints + Key Vault)"]
    GOV["Azure Policy + RBAC + Backup"] --> HUB
```

## Quick Start
```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform plan
```
