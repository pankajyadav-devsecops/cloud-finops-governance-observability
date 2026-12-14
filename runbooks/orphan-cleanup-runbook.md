# Orphaned Resource Cleanup Runbook

## Safe Lifecycle (Tag -> Snapshot -> Delete)
1. **Discovery:** Run `Find-OrphanedResources.ps1` weekly via Azure Automation or GitHub Actions.
2. **Quarantine Tagging:** Apply `OrphanCandidate=true` and `DeleteAfter=<Date+14d>` tags to unattached disks and unused Public IPs.
3. **Owner Notification:** Notify `CostCenter` / `Owner` tag contact via Teams/Email.
4. **Snapshot & Delete:** For disks older than 14 days without exemption, take an incremental snapshot (optional retention) and delete the unattached disk/PIP.
