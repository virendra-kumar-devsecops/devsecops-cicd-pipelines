# DevSecOps CI/CD Pipeline Templates

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-Reusable_Workflows-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![DevSecOps](https://img.shields.io/badge/DevSecOps-Shift_Left_Security-00D2FF?style=for-the-badge&logo=security&logoColor=white)](https://github.com/virendra-kumar-devsecops/devsecops-cicd-pipelines)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Enterprise-grade, reusable **DevSecOps CI/CD** pipeline templates for **Trunk-Based Development** and automated **Terraform IaC** delivery with shift-left security scanning, FinOps cost estimation, gated apply, and scheduled drift detection.

## Pipeline Architecture

```mermaid
flowchart LR
    PR["Trunk-Based PR / Push"] --> VAL["1. Validate (fmt & validate)"]
    VAL --> SEC["2. Security Scan (tfsec & checkov)"]
    SEC --> COST["3. Cost Estimation (Infracost)"]
    COST --> PLAN["4. Terraform Plan"]
    PLAN --> APPLY["5. Gated Apply (dev -> uat -> prod)"]
    APPLY --> DRIFT["6. Scheduled Drift Detection"]
```

## Repository Structure

```text
devsecops-cicd-pipelines/
├── .github/
│   └── workflows/
│       └── devsecops-iac-pipeline.yml
├── templates/
│   ├── stage-validate.yml
│   ├── stage-security-scan.yml
│   ├── stage-cost-estimation.yml
│   ├── stage-apply.yml
│   └── stage-drift-detection.yml
├── scripts/
│   └── run-drift-check.sh
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

1. Reference `.github/workflows/devsecops-iac-pipeline.yml` in your Terraform repository.
2. Configure repository secrets: `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`, `INFRACOST_API_KEY`.
3. Open a Pull Request against `main` to trigger `validate`, `security-scan`, and `cost-estimation`.
