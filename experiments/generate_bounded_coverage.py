from pathlib import Path

target = Path("lean/CollatzBoundedCoverage.lean")

numbers = list(range(3, 1001, 4))

lines = [
    "import Lean",
    "import CollatzGeneratedCertificates",
    "",
    "set_option maxRecDepth 100000",
    "set_option maxHeartbeats 0",
    "",
    "namespace CollatzLab",
    "",
    "theorem bounded_descent_to_1000",
    "    (n : Nat)",
    "    (hn : n <= 1000)",
    "    (hr : n % 4 = 3) :",
    "    exists t : Nat, iterate t n < n := by",
]


def generate_branches(values, indent):
    pad = " " * indent

    if len(values) == 1:
        n = values[0]
        lines.append(
            f"{pad}have he : n = {n} := by omega"
        )
        lines.append(f"{pad}subst n")
        lines.append(
            f"{pad}exact generated_descent_{n}"
        )
        return

    middle = len(values) // 2
    boundary = values[middle - 1]

    lines.append(
        f"{pad}by_cases h : n <= {boundary}"
    )

    lines.append(f"{pad}·")
    generate_branches(values[:middle], indent + 2)

    lines.append(f"{pad}·")
    generate_branches(values[middle:], indent + 2)


generate_branches(numbers, 2)

lines.extend([
    "",
    "end CollatzLab",
    "",
    "#print axioms CollatzLab.bounded_descent_to_1000",
    "",
])

target.write_text("\n".join(lines), encoding="utf-8")

print(f"Generated coverage for {len(numbers)} integers.")
print(f"Saved to: {target}")
