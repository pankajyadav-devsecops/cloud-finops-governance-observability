"""FinOps spend anomaly detector and optimization estimator."""

import argparse
import sys


def analyze_spend(baseline: float, current: float, threshold_pct: float) -> tuple[bool, float]:
    """Compare current spend against baseline and return (is_anomaly, delta_pct)."""
    if baseline <= 0:
        raise ValueError("Baseline spend must be greater than zero.")
    delta_pct = ((current - baseline) / baseline) * 100.0
    return delta_pct > threshold_pct, delta_pct


def main() -> int:
    parser = argparse.ArgumentParser(description="Analyze cloud spend anomalies.")
    parser.add_argument("--baseline-spend", type=float, required=True)
    parser.add_argument("--current-spend", type=float, required=True)
    parser.add_argument("--threshold-pct", type=float, default=20.0)
    args = parser.parse_args()

    is_anomaly, delta_pct = analyze_spend(
        args.baseline_spend, args.current_spend, args.threshold_pct
    )
    print(
        f"Baseline: ${args.baseline_spend:,.2f} | Current: ${args.current_spend:,.2f} "
        f"| Delta: {delta_pct:+.2f}%"
    )
    if is_anomaly:
        print(f"[ALERT] Spend anomaly exceeds +{args.threshold_pct:.1f}% threshold!")
        return 2

    print("[OK] Spend variance within normal FinOps threshold.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
