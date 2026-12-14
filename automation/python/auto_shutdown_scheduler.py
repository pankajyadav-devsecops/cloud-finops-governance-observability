"""Evaluate non-production VM off-hours auto-shutdown eligibility."""

from dataclasses import dataclass
from datetime import datetime, timezone


@dataclass(frozen=True)
class VirtualMachine:
    name: str
    environment: str
    auto_shutdown_exempt: bool = False


def should_deallocate(vm: VirtualMachine, utc_hour: int) -> bool:
    """Return True if a non-prod VM should be deallocated during off-hours (14:00-02:00 UTC)."""
    if vm.environment.lower() == "prod" or vm.auto_shutdown_exempt:
        return False
    return utc_hour >= 14 or utc_hour < 2


if __name__ == "__main__":
    now_hour = datetime.now(timezone.utc).hour
    sample_fleet = [
        VirtualMachine("vm-app-dev-01", "dev"),
        VirtualMachine("vm-app-uat-01", "uat"),
        VirtualMachine("vm-erp-prod-01", "prod"),
    ]
    for vm in sample_fleet:
        action = "DEALLOCATE" if should_deallocate(vm, now_hour) else "KEEP_RUNNING"
        print(f"{vm.name} ({vm.environment}) -> {action}")
