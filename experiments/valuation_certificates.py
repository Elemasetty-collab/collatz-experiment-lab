"""Exact residue classes and endpoint descent for odd-only Collatz valuation words."""

import argparse
import csv
import math
from collections import Counter
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.colors import ListedColormap, LogNorm
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
from matplotlib.ticker import MaxNLocator

PHASE_LIMIT = 32


@dataclass(frozen=True)
class Certificate:
    valuations: tuple[int, ...]
    total: int
    multiplier: int
    offset: int
    residue: int

    @property
    def denominator(self) -> int:
        return 1 << self.total

    @property
    def modulus(self) -> int:
        return 2 * self.denominator

    @property
    def difference(self) -> int:
        return self.denominator - self.multiplier

    @property
    def threshold(self) -> int | None:
        if self.difference > 0:
            return self.offset // self.difference + 1
        return None

    def first_start_at_least(self, minimum: int) -> int:
        periods = max(0, (minimum - self.residue + self.modulus - 1) // self.modulus)
        return self.residue + self.modulus * periods


def certify(valuations: tuple[int, ...]) -> Certificate:
    if not valuations or any(r < 1 for r in valuations):
        raise ValueError("supply a nonempty word of positive valuations")
    total = offset = 0
    multiplier = 1
    for valuation in valuations:
        offset = 3 * offset + (1 << total)
        multiplier *= 3
        total += valuation
    denominator = 1 << total
    modulus = 2 * denominator
    residue = ((denominator - offset) * pow(multiplier, -1, modulus)) % modulus
    return Certificate(valuations, total, multiplier, offset, residue)


def trace(start: int, steps: int) -> tuple[tuple[int, ...], list[int]]:
    if start < 1 or start % 2 == 0:
        raise ValueError("the odd-only map requires a positive odd start")
    valuations = []
    values = [start]
    for _ in range(steps):
        numerator = 3 * values[-1] + 1
        valuation = (numerator & -numerator).bit_length() - 1
        valuations.append(valuation)
        values.append(numerator >> valuation)
    return tuple(valuations), values


def offset_bounds(length: int, total: int) -> tuple[int, int]:
    """Sharp bounds over positive valuation words of the given length and sum."""
    first_term = 3**(length - 1)
    minimum = 3 * first_term - (1 << length)
    maximum = first_term + (1 << (total - length)) * (minimum - first_term)
    return minimum, maximum


def compositions(total: int) -> Iterator[tuple[int, ...]]:
    if total == 0:
        yield ()
        return
    for first in range(1, total + 1):
        for suffix in compositions(total - first):
            yield (first, *suffix)


CERTIFICATE_COLUMNS = [
    "valuation_word", "odd_only_steps", "cumulative_valuation", "multiplier",
    "offset", "denominator_minus_multiplier", "residue", "modulus",
    "least_realizer_above_one", "scalar_descent_threshold", "first_descending_realizer",
    "excluded_realizers_above_one", "endpoint_status",
]


def certificate_row(cert: Certificate) -> list:
    least = cert.first_start_at_least(3)
    threshold = cert.threshold
    if threshold is None:
        first = excluded = None
        status = "no_endpoint_descent"
    else:
        first = cert.first_start_at_least(threshold)
        excluded = (first - least) // cert.modulus
        status = "strict_descent_tail" if excluded else "all_realizers_above_one"
    return [
        " ".join(map(str, cert.valuations)), len(cert.valuations), cert.total, cert.multiplier,
        cert.offset, cert.difference, cert.residue, cert.modulus,
        least, threshold, first, excluded, status,
    ]


def write_certificates(output: Path, cap: int) -> Counter[str]:
    statuses: Counter[str] = Counter()
    with (output / "valuation-certificates.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow(CERTIFICATE_COLUMNS)
        for total in range(1, cap + 1):
            for word in compositions(total):
                row = certificate_row(certify(word))
                statuses[row[-1]] += 1
                table.writerow(row)

    with (output / "valuation-examples.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow(["initial_value", "endpoint_value", "first_descent_step", *CERTIFICATE_COLUMNS])
        for start, steps in ((3, 2), (27, 37), (165, 17)):
            word, values = trace(start, steps)
            first_descent = next((i for i, value in enumerate(values) if value < start), None)
            table.writerow([start, values[-1], first_descent, *certificate_row(certify(word))])
    return statuses


def write_phase_diagram(output: Path) -> None:
    thresholds = np.full((PHASE_LIMIT, PHASE_LIMIT), np.nan)
    noncontractive = np.full_like(thresholds, np.nan)
    with (output / "valuation-phase-bounds.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow([
            "odd_only_steps", "cumulative_valuation", "valuation_words", "min_offset",
            "max_offset", "denominator_minus_multiplier", "uniform_descent_threshold",
        ])
        for total in range(1, PHASE_LIMIT + 1):
            for length in range(1, total + 1):
                minimum, maximum = offset_bounds(length, total)
                difference = (1 << total) - 3**length
                threshold = None
                if difference > 0:
                    threshold = maximum // difference + 1
                    thresholds[total - 1, length - 1] = threshold
                else:
                    noncontractive[total - 1, length - 1] = 1
                table.writerow([
                    length, total, math.comb(total - 1, length - 1), minimum, maximum,
                    difference, threshold,
                ])

    fig, ax = plt.subplots(figsize=(8.1, 6.5), layout="constrained")
    fig.suptitle("Endpoint descent by cumulative valuation", fontsize=16, weight="bold")
    ax.set_title("Sharp additive bounds over all words with the same K and R", fontsize=10)
    edges = np.arange(PHASE_LIMIT + 1) + 0.5
    ax.pcolormesh(edges, edges, noncontractive, cmap=ListedColormap(["#DFE4EC"]))
    colors = ax.pcolormesh(
        edges, edges, thresholds, cmap="viridis", norm=LogNorm(vmin=1, vmax=np.nanmax(thresholds)),
    )
    boundary_k = PHASE_LIMIT / math.log2(3)
    ax.plot([0.75, boundary_k], [0.75 * math.log2(3), PHASE_LIMIT],
            color="#283648", linewidth=1.25, linestyle="--")
    ax.scatter(17, 27, facecolors="none", edgecolors="white", s=77, linewidths=1.75, zorder=4)
    ax.annotate(
        "Orbit from 165", xy=(17, 27), xytext=(22, 30), fontsize=9,
        color="#283648", arrowprops={"arrowstyle": "->", "color": "#283648"},
    )
    ax.set(
        xlim=(0.5, PHASE_LIMIT + 0.5), ylim=(0.5, PHASE_LIMIT + 0.5),
        xlabel="Odd-only iterations K", ylabel="Cumulative valuation R",
    )
    for axis in (ax.xaxis, ax.yaxis):
        axis.set_major_locator(MaxNLocator(nbins=8, integer=True))
    ax.legend(handles=[
        Line2D([], [], color="#283648", linestyle="--", label=r"$R=K\log_2 3$"),
        Patch(facecolor="#DFE4EC", label=r"$2^R<3^K$"),
        Patch(facecolor="white", edgecolor="#C8D0DC", label=r"$R<K$ (no valuation word)"),
    ], loc="lower right")
    bar = fig.colorbar(colors, ax=ax, pad=0.02)
    bar.set_label("Uniform sufficient start (log scale)")
    fig.savefig(output / "valuation-phase-diagram.png", dpi=225, facecolor="white")
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-total-valuation", type=int, default=16,
                        help="enumerate words through this sum (work grows exponentially)")
    parser.add_argument("--output", type=Path, default=Path("results/valuation-certificates"))
    args = parser.parse_args()
    if args.max_total_valuation < 1:
        parser.error("--max-total-valuation must be positive")
    args.output.mkdir(parents=True, exist_ok=True)
    write_certificates(args.output, args.max_total_valuation)
    write_phase_diagram(args.output)
    print(f"Exported {(1 << args.max_total_valuation)-1:,} valuation words to {args.output}.")


if __name__ == "__main__":
    main()
