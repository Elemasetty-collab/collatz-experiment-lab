"""Search odd Collatz residue classes for exact descent certificates."""

import argparse
import csv
from collections.abc import Iterator
from dataclasses import dataclass
from itertools import groupby
from operator import attrgetter
from pathlib import Path
from typing import NamedTuple

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator, PercentFormatter


@dataclass(frozen=True)
class Prefix:
    """For n in the class, the shortened iterate is (multiplier*n + offset)/modulus."""

    residue: int
    multiplier: int
    offset: int
    odd_steps: int


class PrefixCheck(NamedTuple):
    depth: int
    prefix: Prefix
    least_start: int
    margin: int


class DepthResult(NamedTuple):
    depth: int
    evaluated_this_depth: int
    evaluated_total: int
    certificates_this_depth: int
    unresolved_this_depth: int
    certified_odd_classes: int
    total_odd_classes: int

    @property
    def coverage(self) -> float:
        return self.certified_odd_classes / self.total_odd_classes


def split(prefix: Prefix, modulus: int) -> tuple[Prefix, Prefix]:
    children = []
    for residue in (prefix.residue, prefix.residue + modulus):
        current = (prefix.multiplier * residue + prefix.offset) // modulus
        if current % 2:
            children.append(Prefix(
                residue,
                3 * prefix.multiplier,
                3 * prefix.offset + modulus,
                prefix.odd_steps + 1,
            ))
        else:
            children.append(Prefix(residue, prefix.multiplier, prefix.offset, prefix.odd_steps))
    return children[0], children[1]


def evaluate_prefixes(max_depth: int, *, halving_first: bool = False) -> Iterator[PrefixCheck]:
    # The shortened map absorbs the forced halving after each odd step.
    # All odd starts take (3*n + 1)/2 at depth one.
    frontier = [Prefix(residue=1, multiplier=3, offset=1, odd_steps=1)]
    for depth in range(1, max_depth + 1):
        modulus = 1 << depth
        next_frontier = []
        odd_children = []
        for prefix in frontier:
            least = prefix.residue if prefix.residue > 1 else prefix.residue + modulus
            margin = (modulus - prefix.multiplier) * least - prefix.offset
            # A positive margin implies a positive slope for the margin as n
            # increases, since the offset is nonnegative.
            yield PrefixCheck(depth, prefix, least, margin)
            if margin <= 0 and depth < max_depth:
                for child in split(prefix, modulus):
                    if halving_first and child.odd_steps > prefix.odd_steps:
                        odd_children.append(child)
                    else:
                        next_frontier.append(child)
        frontier = next_frontier + odd_children


def search(max_depth: int, output: Path) -> list[DepthResult]:
    total_odd_classes = 1 << (max_depth - 1)
    certified_classes = evaluated_total = 0
    progress = []

    with (output / "descent-certificates.csv").open("w", encoding="utf-8", newline="") as file:
        certificates = csv.writer(file)
        certificates.writerow([
            "residue", "modulus", "shortened_steps", "original_steps",
            "multiplier", "offset", "least_start_above_one", "descent_margin_numerator",
        ])
        for depth, layer in groupby(evaluate_prefixes(max_depth), key=attrgetter("depth")):
            modulus = 1 << depth
            evaluated = certified_here = 0
            for _, prefix, least, margin in layer:
                evaluated += 1
                if margin > 0:
                    certified_here += 1
                    certified_classes += 1 << (max_depth - depth)
                    certificates.writerow([
                        prefix.residue, modulus, depth, depth + prefix.odd_steps,
                        prefix.multiplier, prefix.offset, least, margin,
                    ])
            evaluated_total += evaluated
            progress.append(DepthResult(
                depth, evaluated, evaluated_total, certified_here,
                evaluated - certified_here, certified_classes, total_odd_classes,
            ))
    return progress


def plot_progress(output: Path, progress: list[DepthResult]) -> None:
    depths = [row.depth for row in progress]
    coverage = [row.coverage for row in progress]
    work = [row.evaluated_total for row in progress]
    fig, (coverage_ax, work_ax) = plt.subplots(
        2, 1, figsize=(8.8, 6.3), layout="constrained", sharex=True,
    )
    fig.suptitle("Exact descent certificates for odd Collatz starts", fontsize=16, weight="bold")
    coverage_ax.set_title(
        f"Deterministic breadth-first search · {coverage[-1]:.2%} certified at depth {depths[-1]}",
        fontsize=10,
    )
    coverage_ax.step(depths, coverage, where="post", color="#5442C4", linewidth=2)
    coverage_ax.scatter([depths[-1]], [coverage[-1]], color="#5442C4", zorder=3, s=25)
    coverage_ax.set(ylabel="Certified odd residue classes", ylim=(-0.04, 1.04))
    coverage_ax.yaxis.set_major_formatter(PercentFormatter(1))
    work_ax.plot(depths, work, color="#127D6A", linewidth=2, marker=".", markersize=5)
    work_ax.set(yscale="log", ylabel="Classes evaluated (log scale)")
    if len(depths) == 1:
        work_ax.set_xticks(depths)
    else:
        work_ax.xaxis.set_major_locator(MaxNLocator(integer=True, nbins=10))
    for ax in (coverage_ax, work_ax):
        ax.set_xlim(depths[0] - 0.35, depths[-1] + 0.35)
        ax.set_xlabel("Shortened Collatz steps")
        ax.tick_params(axis="x", labelbottom=True)
        ax.grid(axis="y", color="#E1E6EF")
        ax.set_axisbelow(True)
        ax.spines[["top", "right"]].set_visible(False)
    fig.savefig(output / "descent-search.png", dpi=220, facecolor="white")
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-depth", type=int, default=20, help="maximum shortened steps (default 20)")
    parser.add_argument("--output", type=Path, default=Path("collatz-lab/results/descent-search"))
    args = parser.parse_args()
    if args.max_depth < 1:
        parser.error("--max-depth must be positive")
    args.output.mkdir(parents=True, exist_ok=True)
    progress = search(args.max_depth, args.output)
    with (args.output / "search-depth.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow([
            "shortened_steps", "classes_evaluated_this_depth", "classes_evaluated_total",
            "certificates_this_depth", "unresolved_classes_this_depth",
            "certified_odd_classes_at_max_modulus", "total_odd_classes_at_max_modulus",
        ])
        table.writerows(progress)
    plot_progress(args.output, progress)
    final = progress[-1]
    print(
        f"Depth {final.depth}: {final.certified_odd_classes:,}/{final.total_odd_classes:,} "
        f"odd classes certified ({final.coverage:.2%})."
    )
    print(
        f"Evaluated {final.evaluated_total:,} classes; "
        f"{final.unresolved_this_depth:,} classes unresolved at the depth limit."
    )
    print(f"Saved the plot and CSV tables in {args.output}")


if __name__ == "__main__":
    main()
