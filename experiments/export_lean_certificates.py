import csv
from pathlib import Path

source = Path("results/prefix_certificates/certificates.csv")
target = Path("lean/CollatzGeneratedCertificates.lean")

with source.open(newline="") as file:
    rows = list(csv.DictReader(file))

lines = [
    "import Lean",
    "import CollatzCertificate",
    "",
    "set_option maxRecDepth 100000",
    "set_option maxHeartbeats 0",
    "",
    "namespace CollatzLab",
    "",
]

for row in rows:
    n = int(row["n"])
    t = int(row["steps"])
    a = int(row["a"])
    m = int(row["m"])
    q = int(row["q"])

    if n != a + m * q:
        raise ValueError(f"Invalid progression for {n}")

    lines.extend([
        f"theorem generated_descent_{n} :",
        f"    ∃ t : Nat, iterate t {n} < {n} := by",
        f"  exact ⟨{t}, certificate_sound {t} {a} {m} {q} (by decide)⟩",
        "",
    ])

lines.extend([
    "end CollatzLab",
    "",
    "#print axioms CollatzLab.generated_descent_703",
    "",
])

target.write_text("\n".join(lines), encoding="utf-8")

print(f"Generated {len(rows)} Lean theorem candidates.")
print(f"Saved to: {target}")
