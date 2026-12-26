import csv
from pathlib import Path

STARTS = [7, 27, 703]
MAX_ODD_STEPS = 256

OUTPUT = Path("results/odd_trajectory_analysis")
OUTPUT.mkdir(parents=True, exist_ok=True)


def analyze_trajectory(n):
    current = n
    total_halvings = 0
    additive = 0
    rows = []

    for s in range(1, MAX_ODD_STEPS + 1):
        value = 3 * current + 1
        r = (value & -value).bit_length() - 1

        additive = 3 * additive + 2 ** total_halvings
        total_halvings += r

        current = value // (2 ** r)

        # Check the exact affine identity.
        numerator = 3 ** s * n + additive
        denominator = 2 ** total_halvings

        if numerator != denominator * current:
            raise ArithmeticError("Affine identity failed")

        margin = (
            (denominator - 3 ** s) * n - additive
        )

        rows.append({
            "start": n,
            "odd_steps": s,
            "halvings": total_halvings,
            "ordinary_steps": s + total_halvings,
            "current": current,
            "additive": additive,
            "descent_margin": margin,
            "below_start": current < n,
        })

        if current < n:
            break

    return rows


def main():
    all_rows = []

    for n in STARTS:
        rows = analyze_trajectory(n)
        all_rows.extend(rows)
        last = rows[-1]

        print(f"\nStarting number: {n}")
        print(f"Odd transitions: {last['odd_steps']}")
        print(f"Ordinary steps: {last['ordinary_steps']}")
        print(f"Final odd value: {last['current']}")
        print(f"Descent found: {last['below_start']}")

    destination = OUTPUT / "odd_trajectory_results.csv"

    with destination.open("w", newline="") as file:
        writer = csv.DictWriter(
            file, fieldnames=all_rows[0].keys()
        )
        writer.writeheader()
        writer.writerows(all_rows)

    print(f"\nResults saved to: {destination}")


if __name__ == "__main__":
    main()
