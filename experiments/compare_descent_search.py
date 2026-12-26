"""Compare two breadth-first orders for finding exact Collatz descent certificates."""

import argparse
import csv
from itertools import accumulate, islice
from pathlib import Path

from matplotlib.ticker import PercentFormatter

from experiments.run_descent_search import evaluate_prefixes, plt


def certified_by_budget(max_depth: int, budget: int | None, *, halving_first: bool) -> list[int]:
    prefixes = evaluate_prefixes(max_depth, halving_first=halving_first)
    weights = (
        (1 << (max_depth - check.depth)) if check.margin > 0 else 0
        for check in islice(prefixes, budget)
    )
    return list(accumulate(weights, initial=0))


def write_results(
    output: Path, standard: list[int], halving_first: list[int], total: int,
) -> None:
    with (output / "coverage-by-budget.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow([
            "prefixes_evaluated", "standard_bfs_certified_odd_classes",
            "halving_first_bfs_certified_odd_classes", "total_odd_classes_at_max_modulus",
        ])
        for budget, (standard_count, halving_count) in enumerate(zip(standard, halving_first, strict=True)):
            table.writerow([budget, standard_count, halving_count, total])


def plot_results(
    output: Path, standard: list[int], halving_first: list[int], total: int, depth: int,
) -> None:
    budgets = range(1, len(standard))
    standard_coverage = [count / total for count in standard[1:]]
    halving_coverage = [count / total for count in halving_first[1:]]
    gap = [100 * (b - a) / total for a, b in zip(standard[1:], halving_first[1:], strict=True)]

    fig, (coverage_ax, gap_ax) = plt.subplots(
        2, 1, figsize=(9, 6.5), layout="constrained", sharex=True,
    )
    fig.suptitle("Which search order certifies descent sooner?", fontsize=16, weight="bold")
    coverage_ax.set_title(f"Odd residue classes modulo $2^{{{depth}}}$ · maximum depth {depth}")
    coverage_ax.step(budgets, standard_coverage, where="post", color="#5442C4",
                     linewidth=2, label="Standard breadth-first")
    coverage_ax.step(budgets, halving_coverage, where="post", color="#127D6A",
                     linewidth=1.7, linestyle="--", label="Halving-first breadth-first")
    coverage_ax.scatter(budgets[-1], standard_coverage[-1], color="#5442C4", s=19)
    coverage_ax.scatter(budgets[-1], halving_coverage[-1], color="#127D6A", s=19)
    coverage_ax.set(ylabel="Certified odd residue classes", ylim=(-0.04, 1.04))
    coverage_ax.yaxis.set_major_formatter(PercentFormatter(1))
    coverage_ax.legend(loc="lower right")

    gap_ax.axhline(0, color="#66748A", linewidth=0.9, linestyle="--")
    gap_ax.step(budgets, gap, where="post", color="#127D6A", linewidth=1.8)
    gap_ax.scatter(budgets[-1], gap[-1], color="#127D6A", s=19)
    gap_ax.set_ylabel("Halving-first advantage\n(percentage points)")
    for ax in (coverage_ax, gap_ax):
        ax.set(xscale="log", xlim=(0.85, budgets[-1] * 1.2), xlabel="Prefixes evaluated (log scale)")
        ax.tick_params(axis="x", labelbottom=True)
        ax.grid(axis="y", color="#E1E6EF")
        ax.set_axisbelow(True)
        ax.spines[["top", "right"]].set_visible(False)
    fig.savefig(output / "descent-search-comparison.png", dpi=220, facecolor="white")
    plt.close(fig)


def run_comparison(
    output: Path, max_depth: int, budget: int | None = None,
) -> tuple[list[int], list[int]]:
    standard = certified_by_budget(max_depth, budget, halving_first=False)
    halving_first = certified_by_budget(max_depth, budget, halving_first=True)
    if len(standard) != len(halving_first):
        raise ArithmeticError("breadth-first orders evaluated different numbers of prefixes")
    total = 1 << (max_depth - 1)
    output.mkdir(parents=True, exist_ok=True)
    write_results(output, standard, halving_first, total)
    plot_results(output, standard, halving_first, total, max_depth)
    return standard, halving_first


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-depth", type=int, default=20)
    parser.add_argument("--budget", type=int, default=50_000, help="prefix evaluations per strategy")
    parser.add_argument("--output", type=Path, default=Path("results/descent-comparison"))
    args = parser.parse_args()
    if args.max_depth < 1 or args.budget < 1:
        parser.error("--max-depth and --budget must both be positive")

    standard, halving_first = run_comparison(args.output, args.max_depth, args.budget)
    total = 1 << (args.max_depth - 1)
    print(f"Budget used: {len(standard)-1:,} prefixes per strategy at depth limit {args.max_depth}.")
    print(f"Standard breadth-first: {standard[-1]:,}/{total:,} ({standard[-1]/total:.2%}).")
    print(f"Halving-first breadth-first: {halving_first[-1]:,}/{total:,} ({halving_first[-1]/total:.2%}).")


if __name__ == "__main__":
    main()
