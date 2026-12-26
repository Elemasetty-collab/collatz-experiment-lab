import csv
from pathlib import Path

MAX_START = 1000
MAX_STEPS = 128

OUTPUT = Path("results/prefix_certificates")
OUTPUT.mkdir(parents=True, exist_ok=True)


def find_certificate(n):
    for t in range(1, MAX_STEPS + 1):
        m = 2 ** t
        a = n % m
        q = n // m

        b = a
        c = m

        valid = True

        for _ in range(t):
            if c % 2 != 0:
                valid = False
                break

            if b % 2 == 0:
                b //= 2
                c //= 2
            else:
                b = 3 * b + 1
                c *= 3

        if valid and b < a and c <= m:
            return {
                "n": n,
                "steps": t,
                "a": a,
                "m": m,
                "q": q,
                "b": b,
                "c": c,
                "endpoint": b + c * q,
            }

    return None


def main():
    certified = []
    unresolved = []

    for n in range(3, MAX_START + 1, 4):
        result = find_certificate(n)

        if result is None:
            unresolved.append(n)
        else:
            certified.append(result)

    fields = [
        "n", "steps", "a", "m",
        "q", "b", "c", "endpoint"
    ]

    with (OUTPUT / "certificates.csv").open(
        "w", newline=""
    ) as file:
        writer = csv.DictWriter(file, fieldnames=fields)
        writer.writeheader()
        writer.writerows(certified)

    print("COLLATZ CERTIFICATE SEARCH")
    print("--------------------------")
    print(f"Maximum starting integer: {MAX_START}")
    print(f"Maximum steps: {MAX_STEPS}")
    print(f"Certified starts: {len(certified)}")
    print(f"Unresolved starts: {len(unresolved)}")

    if unresolved:
        print("First unresolved starts:", unresolved[:20])

    print(f"Results saved to: {OUTPUT}")


if __name__ == "__main__":
    main()
