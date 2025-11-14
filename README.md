
# Welcome to your CloudGo AI Project: TradeGuard Analyzer Backend Infrastructure on GCP

## Project Info

**URL**: https://cloudgoai.app/Home#Chat/UTWGPCFzcWee7swjOESm

This repository contains a **Terraform project generated with CloudGo AI**.

It is scaffolded with:
- **Deployment scripts** for installing required tools and deploying infrastructure.
- **Validation scripts** (linting, security checks) to ensure correctness.


For more details about the Terraform code itself, see the [terraform/README.md](./terraform/README.md).

---

## Quickstart

You can use this project locally or though github actions.

### Local

```sh
# 1. Clone this repository
git clone <your-repo-url>
cd TradeGuard Analyzer Backend Infrastructure on GCP

# 2. Install dependencies (choose one provider)
./scripts/install.sh aws
or:
./scripts/install.sh gcp
or:
./scripts/install.sh azure

# 3. Validate the configuration
./scripts/check.sh

# 4. Deploy the infrastructure
./scripts/deploy.sh
```

Read the [github workflow doc](docs/cicd-setup-gcp.md) for more details on how to use the github actions instead.

---

## Requirements

- Terraform (installed automatically via scripts/install.sh, but you can install manually if preferred).
- Cloud provider CLI (AWS CLI, gcloud CLI, or Azure CLI depending on the selected provider).
- GitHub Actions (optional) for CI/CD automation.
- Infracost if you want to re-run or adjust cost estimation.

---

## How can I edit this code?

You can work with this project in multiple ways:

**Use CloudGo AI**  
Return to your [CloudGo AI Project](https://cloudgoai.app/Home#Chat/UTWGPCFzcWee7swjOESm) and keep prompting.  
Any changes made in CloudGo AI can be committed with the github button to this repo.

**Use your preferred IDE**  
Clone this repo locally and push changes. All changes will remain compatible with CloudGo AI.  

**Edit directly in GitHub**  
Navigate to any file in GitHub, click the pencil icon, make edits, and commit.

**Use GitHub Codespaces**  
Click the "Code" button in your repository, choose "Codespaces", and launch a new development environment directly in your browser.

---

## Generation Prompt
The following prompt was used to generate this project:

build me a backend for this app

---

## References

- [Deployment instructions](./deploy.md)  
- [Provider-specific deployment instructions](./docs/deploy_gcp.md)  
- [Cost estimate (Infracost)](./docs/infracost.json)  
- [Terraform project README](./terraform/README.md)  

---

## Terraform Documentation Found
| Metric                               | Value                   |
|--------------------------------------|-------------------------|
| Total Nodes Scanned                 | 8,692         |
| Relevant Files Analyzed             | 120         |
| Context Files Selected              | 11           |

## Documentation Links
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_service_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_service_iam)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret_iam)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/sql_database_instance](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/sql_database_instance)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret_version](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/secret_manager_secret_version)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_service](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_service)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_alert_policy](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_alert_policy)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/logging_project_sink](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/logging_project_sink)
- [https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_iam](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_iam)

