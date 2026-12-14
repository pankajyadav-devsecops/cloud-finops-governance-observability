# Cost Anomaly Triage Runbook

## Investigation Workflow
1. **Confirm Alert Scope:** Identify subscription, resource group, and meter category driving the >20% spend spike.
2. **Check Recent IaC Deployments:** Review recent merges in `azure-enterprise-landing-zone` and Infracost PR reports.
3. **Verify Log Ingestion & Egress:** Inspect Log Analytics daily ingestion cap and Azure Firewall outbound data processed.
4. **Mitigate & Optimize:**
   - Deallocate idle non-prod compute via `auto_shutdown_scheduler.py`.
   - Rightsize underutilized VMs flagged by KQL (`AvgCpu < 5%`).
   - Apply Azure Savings Plan / Reserved Instances for steady-state Tier-1 workloads.
