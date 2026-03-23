# AWS Cost Optimization Audit (Template + Toolkit)

This folder contains a practical, **fill-in** AWS cost optimization audit, plus optional scripts to collect evidence with the AWS CLI.

## How to use

1. Open `audit/AWS-Cost-Optimization-Audit.md` and fill in the bracketed sections.
2. (Optional) Run the evidence collection script:
   - PowerShell: `.\scripts\collect-inventory.ps1 -OutputDir .\output -Region eu-north-1`
   - Skip Cost Explorer (if permissions/service not enabled): `.\scripts\collect-inventory.ps1 -OutputDir .\output -Region eu-north-1 -IncludeCostExplorer:$false`
3. Paste key numbers and attach exported files (JSON/CSV) into `output/`.

## Tests (CI/CD-ready)

This project uses Pester tests for the PowerShell evidence collection module.

- Local (works with older Pester 3.x): `Invoke-Pester -Script .\tests\collect-inventory.Tests.ps1`
- Local (Pester 5.x+): `Invoke-Pester -Configuration .\PesterConfiguration.psd1 -CI`

CI runs on GitHub Actions via `.github/workflows/ci.yml` and installs Pester 5.x in the runner before executing tests.

## What you get

- A structured audit report with recommendations and an action plan
- A checklist to keep the audit consistent
- A repeatable evidence collection script (AWS CLI required)
- A small PowerShell module (`scripts/AwsOptimizationAudit.psm1`) to make evidence collection testable

## Prerequisites (optional scripts)

- AWS CLI v2 installed and configured (`aws configure`), with permissions to call read-only APIs.
- For Cost Explorer queries: `ce:GetCostAndUsage` (and related) permissions.

## Project layout

- Audit report: `audit/AWS-Cost-Optimization-Audit.md`
- Checklist: `checklists/Cost-Optimization-Checklist.md`
- Evidence collection:
  - Entry script: `scripts/collect-inventory.ps1`
  - Module: `scripts/AwsOptimizationAudit.psm1`
- Tests: `tests/`
- Evidence output (ignored by git): `output/`

## Data handling

The `output/` folder may contain account identifiers and cost data. Treat it as sensitive.
