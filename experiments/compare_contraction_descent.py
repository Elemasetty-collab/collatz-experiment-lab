import csv
from pathlib import Path

MAX_START = 1000
MAX_ODD_STEPS = 256

OUTPUT = Path("results/contraction_descent")
OUTPUT.mkdir(parents=True, exist_ok=True)


def analyze(n):
    current = n
    R = 0
    B = 0

    first_contraction = None

    for s in range(1, MAX_ODD_STEPS + 1):
        value = 3 * current + 1

        r = (value & -value).bit_length() - 1

        B = 3 * B + 2 ** R
        R += r
        current = value >> r

        p = 3 ** s
        d = 2 ** R

        if d * current != p * n + B:
            raise ArithmeticError("Affine identity failed")

        if first_contraction is None and p < d:
            first_contraction = s

        if current < n:
            return {
                "start": n,
                "first_contraction": first_contraction,
                "first_descent": s,
                "delay": s - first_contraction,
                "endpoint": current,
                "halvings": R,
            }

    return {
        "start": n,
        "first_contraction": first_contraction,
        "first_descent": None,
        "delay": None,
        "endpoint": current,
        "halvings": R,
    }


def main():
    rows = [
        analyze(n)
        for n in range(3, MAX_START + 1, 4)
    ]

    resolved = [
        row for row in rows
        if row["first_descent"] is not None
    ]

    same_step = [
        row for row in resolved
        if row["delay"] == 0
    ]

    delayed = [
        row for row in resolved
        if row["delay"] > 0
    ]

    unresolved = [
        row for row in rows
        if row["first_descent"] is None
    ]

    destination = OUTPUT / "comparison.csv"

    with destination.open("w", newline="") as file:
        writer = csv.DictWriter(
            file, fieldnames=rows[0].keys()
        )
        writer.writeheader()
        writer.writerows(rows)

    print("CONTRACTION AND DESCENT ANALYSIS")
    print("--------------------------------")
    print(f"Tested starts: {len(rows)}")
    print(f"Descent found: {len(resolved)}")
    print(f"Same-step descent: {len(same_step)}")
    print(f"Delayed descent: {len(delayed)}")
    print(f"Unresolved: {len(unresolved)}")

    if delayed:
        print("First delayed examples:")
        for row in delayed[:10]:
            print(row)

    print(f"Results saved to: {destination}")


if __name__ == "__main__":
    main()
