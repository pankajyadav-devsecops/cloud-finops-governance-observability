# Cloud FinOps, Governance & Observability

[![FinOps](https://img.shields.io/badge/FinOps-Cost%20Optimization-10B981?style=for-the-badge)](#architecture--governance-loop)
[![Azure Policy](https://img.shields.io/badge/Governance-Azure%20Policy-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](#repository-structure)
[![PowerShell](https://img.shields.io/badge/Automation-PowerShell%207-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](#quick-start)
[![Python](https://img.shields.io/badge/Analytics-Python%203.11-F59E0B?style=for-the-badge&logo=python&logoColor=white)](#quick-start)

Unified **Cloud FinOps, Policy Governance, and Observability** toolkit for Azure enterprises. Automates orphaned resource discovery, mandatory cost-allocation tagging, SKU guardrails via Azure Policy, KQL waste/security telemetry, and operational cost anomaly triage.

---

## Architecture & Governance Loop

```mermaid
flowchart LR
    Policies["Azure Policy Guardrails<br/>Tags + Allowed SKUs"] --> Telemetry["Azure Monitor & Log Analytics<br/>KQL Waste & Security Queries"]
    Telemetry --> Automation["PowerShell & Python Engines<br/>Orphan Finder + Budget Analyzer"]
    Automation --> Alerts["Budget & Anomaly Alerts<br/>80% / 100% Thresholds"]
    Alerts --> Runbooks["Remediation Runbooks<br/>Rightsizing + Cleanup"]
    Runbooks --> Policies
```

---

## Repository Structure

```text
cloud-finops-governance-observability/
├── automation/
│   ├── powershell/
│   │   ├── Find-OrphanedResources.ps1     # Unattached disks, unused Public IPs & idle NICs
│   │   └── Enforce-TagCompliance.ps1      # Audits missing FinOps cost-center tags
│   └── python/
│       ├── finops_budget_analyzer.py      # Spend anomaly & rightsizing savings analyzer
│       └── auto_shutdown_scheduler.py     # Non-prod off-hours compute schedule evaluator
├── policies/
│   ├── require-mandatory-tags.json        # Azure Policy enforcing Environment/Owner/CostCenter
│   └── allowed-vm-skus-nonprod.json       # Azure Policy blocking oversized SKUs in Dev/UAT
├── observability/
│   ├── kql-queries.kql                    # KQL for idle VMs, Firewall blocks & KV audit
│   └── finops-alert-rules.json            # Budget threshold & anomaly alert specification
├── runbooks/
│   ├── orphan-cleanup-runbook.md          # Safe tag-archive-delete orphan lifecycle
│   └── cost-anomaly-triage.md             # FinOps spike investigation & mitigation SOP
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

### 1. Discover Orphaned Azure Resources (PowerShell)

```powershell
.\automation\powershell\Find-OrphanedResources.ps1 -SubscriptionId "<SUBSCRIPTION_ID>"
```

### 2. Run Budget Anomaly Analyzer (Python)

```bash
python automation/python/finops_budget_analyzer.py \
  --baseline-spend 12000 \
  --current-spend 15600 \
  --threshold-pct 20
```
