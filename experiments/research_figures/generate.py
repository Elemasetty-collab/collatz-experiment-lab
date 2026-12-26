"""Generate the Collatz research gallery, plots and exact CSV data."""

import argparse
import csv
import math
from dataclasses import dataclass
from itertools import groupby
from pathlib import Path

import numpy as np
from matplotlib.ticker import MaxNLocator, NullLocator, PercentFormatter

from experiments.compare_descent_search import run_comparison
from experiments.run_collatz_experiments import calculate, plt, positive_integer
from experiments.run_descent_search import search
from experiments.valuation_certificates import write_certificates, write_phase_diagram

MODULUS = 64
DISPLAY_STEPS = 160
SEARCH_DEPTH = 20
COMPARISON_BUDGET = 50_000
VALUATION_CAP = 16
COLOR = "#5543cb"
DESCENT_COLOR = "#127d6a"


@dataclass(frozen=True)
class Prefix:
    step: int
    value: int
    odd_steps: int
    even_steps: int
    multiplier: int
    denominator: int
    offset: int
    minimum_start: int | None


def prefixed_trajectory(seed: int, step_limit: int) -> list[Prefix]:
    values = calculate(seed, step_limit, keep_values=True).values
    assert values is not None
    rows = [Prefix(0, seed, 0, 0, 1, 1, 0, None)]
    odd = even = offset = 0
    multiplier = denominator = 1

    for step, previous in enumerate(values[:-1], start=1):
        if previous % 2:
            odd += 1
            multiplier *= 3
            offset = 3 * offset + denominator
        else:
            even += 1
            denominator *= 2
        coefficient = denominator - multiplier
        minimum = offset // coefficient + 1 if coefficient > 0 else None
        value = values[step]
        if denominator * value != multiplier * seed + offset:
            raise ArithmeticError("affine identity differs from the exact trajectory")
        if (minimum is not None and seed >= minimum) != (value < seed):
            raise ArithmeticError("descent inequality differs from the exact trajectory")
        rows.append(Prefix(step, value, odd, even, multiplier, denominator, offset, minimum))

    return rows


def residue_heatmap(output: Path, end: int, step_limit: int) -> tuple[int, int, int | None]:
    window = min(step_limit, DISPLAY_STEPS)
    residues = np.arange(1, MODULUS, 2)
    totals = np.zeros(len(residues), dtype=np.int64)
    first_hits = np.zeros((len(residues), window + 1), dtype=np.int64)
    observed = 0
    longest = None
    for start in range(3, end + 1, 2):
        slot = (start % MODULUS) // 2
        totals[slot] += 1
        time = calculate(start, step_limit).first_descent
        if time is not None:
            observed += 1
            longest = time if longest is None else max(longest, time)
            if time <= window:
                first_hits[slot, time] += 1
    counts = first_hits.cumsum(axis=1)[:, 1:]
    fractions = np.full(counts.shape, np.nan, dtype=float)
    np.divide(counts, totals[:, None], out=fractions, where=totals[:, None] != 0)
    last = end if end % 2 else end - 1

    with (output / "descent-by-residue.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow([
            "odd_start_min", "odd_start_max", "step_limit", "modulus", "residue",
            "by_step", "starts_in_class", "first_descents_by_step", "fraction",
        ])
        for slot, residue in enumerate(residues):
            for step in range(1, window + 1):
                count = counts[slot, step - 1]
                fraction = fractions[slot, step - 1] if totals[slot] else ""
                table.writerow([3, last, step_limit, MODULUS, residue, step, totals[slot], count, fraction])

    fig, ax = plt.subplots(figsize=(9.2, 7.9), layout="constrained")
    fig.suptitle("First descent by odd residue class", weight="bold")
    ax.set_title(
        f"{totals.sum():,} odd starts from 3 to {last:,}  ·  classes modulo {MODULUS}",
        fontsize=10,
    )
    colormap = plt.get_cmap("viridis").with_extremes(bad="#e8e9ef")
    colored = ax.pcolormesh(
        np.arange(window + 1) + 0.5, np.arange(0, MODULUS + 1, 2), fractions,
        shading="flat", cmap=colormap, vmin=0, vmax=1, rasterized=True,
    )
    ax.set(xscale="log", xlim=(0.5, window + 0.5), ylim=(0, MODULUS))
    ax.set_xticks([tick for tick in (1, 2, 4, 8, 16, 32, 64, 128) if tick <= window])
    ax.get_xaxis().set_major_formatter("{x:.0f}")
    ax.xaxis.set_minor_locator(NullLocator())
    ax.set_yticks(residues)
    ax.tick_params(axis="y", labelsize=8)
    ax.set_xlabel("Iteration budget k (log scale)")
    ax.set_ylabel("Odd residue of the starting integer modulo 64")
    legend = fig.colorbar(colored, ax=ax, pad=0.02, format=PercentFormatter(1))
    legend.set_label("Starts in class that fell below their initial value by k")
    fig.savefig(output / "descent-by-residue.png", dpi=240, facecolor="white")
    plt.close(fig)

    return int(totals.sum()), observed, longest


def affine_threshold(output: Path, seed: int, prefix: list[Prefix]) -> Prefix | None:
    with (output / "affine-descent-threshold.csv").open("w", encoding="utf-8", newline="") as file:
        table = csv.writer(file)
        table.writerow([
            "starting_integer", "iteration", "value", "odd_steps", "even_steps", "multiplier",
            "denominator", "offset", "minimum_start_for_matching_prefix",
        ])
        for row in prefix:
            table.writerow([
                seed, row.step, row.value, row.odd_steps, row.even_steps,
                row.multiplier, row.denominator, row.offset, row.minimum_start,
            ])

    first = next((row for row in prefix if row.value < seed), None)
    steps = [row.step for row in prefix]
    log_slopes = [row.odd_steps * math.log2(3) - row.even_steps for row in prefix]
    feasible = [row for row in prefix if row.minimum_start is not None]

    fig, (slope_ax, bound_ax) = plt.subplots(2, 1, sharex=True, figsize=(9.2, 7.2), layout="constrained")
    fig.suptitle(f"Exact descent test along the orbit from {seed:,}", weight="bold")
    slope_ax.set_title("One affine map for each observed parity prefix", fontsize=10)
    slope_ax.axhline(0, color="#687489", linestyle="--", linewidth=1, label="Slope = 1")
    slope_ax.plot(steps, log_slopes, color=COLOR, linewidth=1.55, marker="." if len(steps) == 1 else None)
    slope_ax.set_ylabel("log₂ (affine slope)")
    slope_ax.legend(loc="upper left")

    seed_level = math.log10(seed)
    bound_ax.axhline(seed_level, color=COLOR, linestyle="--", linewidth=1.2, label=f"Starting value {seed:,}")
    shaded_label = "No finite threshold (d ≤ a)"
    for missing, rows in groupby(prefix, key=lambda row: row.minimum_start is None):
        if missing:
            span = [row.step for row in rows]
            bound_ax.axvspan(span[0] - 0.5, span[-1] + 0.5, color="#e9eff7", zorder=0, label=shaded_label)
            shaded_label = "_nolegend_"
    if feasible:
        bound_ax.scatter(
            [row.step for row in feasible], [math.log10(row.minimum_start) for row in feasible],
            color=DESCENT_COLOR, s=24, zorder=3, label="Threshold for starts with the same parity prefix",
        )
    else:
        bound_ax.text(
            0.5, 0.5, "The observed prefixes have no finite descent threshold",
            transform=bound_ax.transAxes, ha="center", va="top",
        )
    if first:
        for ax in (slope_ax, bound_ax):
            ax.axvline(first.step, color=DESCENT_COLOR, linewidth=1.2, alpha=0.68)
        bound_ax.scatter(
            first.step, math.log10(first.minimum_start), s=86, facecolors="none",
            edgecolors=DESCENT_COLOR, linewidths=1.4, zorder=4,
        )
        bound_ax.text(
            0.02, 0.08,
            f"First descent at k = {first.step}  ·  value = {first.value:,}  ·  threshold = {first.minimum_start:,}",
            transform=bound_ax.transAxes, color="#146453", fontsize=9.5,
            bbox={"facecolor": "white", "edgecolor": "#dbe9e5", "boxstyle": "round,pad=0.25"},
        )
    bound_ax.set_ylabel("log₁₀ (starting integer)")
    bound_ax.legend(loc="upper left")
    last_step = steps[-1]
    anchors = {0, last_step}
    spacing = max(1, last_step / 20)
    if first and spacing <= first.step <= last_step - spacing:
        anchors.add(first.step)
    regular_ticks = MaxNLocator(nbins=7, integer=True).tick_values(0, last_step)
    ticks = anchors | {
        int(tick) for tick in regular_ticks
        if 0 < tick < last_step and all(abs(tick - anchor) >= spacing for anchor in anchors)
    }
    bound_ax.set_xlim(-0.5, last_step + 0.5)
    bound_ax.set_xticks(sorted(ticks))
    for ax in (slope_ax, bound_ax):
        ax.set_xlabel("Iteration k (Collatz steps)")
        ax.tick_params(axis="x", labelbottom=True)
        ax.grid(axis="y", color="#e0e5ef", linewidth=0.8)
        ax.set_axisbelow(True)
        ax.spines["top"].set_visible(False)
        ax.spines["right"].set_visible(False)
    fig.savefig(output / "affine-descent-threshold.png", dpi=240, facecolor="white")
    plt.close(fig)
    return first


def research_sections(output: Path) -> tuple[str, str]:
    standard, halving = run_comparison(output, SEARCH_DEPTH)
    total_classes = 1 << (SEARCH_DEPTH - 1)
    depth_results = search(SEARCH_DEPTH, output)
    if standard[-1] != halving[-1] or standard[-1] != depth_results[-1].certified_odd_classes:
        raise ArithmeticError("complete searches disagree on coverage")
    covered = standard[-1]
    standard_checks, halving_checks = standard.index(covered), halving.index(covered)
    improvement = 1 - halving_checks / standard_checks
    budget = min(COMPARISON_BUDGET, len(standard) - 1)
    comparison = f"""
    <article class="card text-card research-card" id="search-comparison">
      <h2>Which search order certifies descent sooner?</h2>
      <p>Both searches use the same exact descent test and a depth limit of {SEARCH_DEPTH} shortened steps. A shortened step sends an even integer to n/2 and an odd integer to (3n + 1)/2. Halving-first examines even branches before odd branches at each depth.</p>
      <div class="table-scroll">
        <table aria-label="Exact descent coverage by search order">
          <thead><tr><th>Search order</th><th>Coverage after {budget:,} checks</th><th>Checks to reach final coverage</th></tr></thead>
          <tbody>
            <tr><td>Standard breadth-first</td><td>{standard[budget] / total_classes:.2%}</td><td>{standard_checks:,}</td></tr>
            <tr><td>Halving-first breadth-first</td><td>{halving[budget] / total_classes:.2%}</td><td>{halving_checks:,}</td></tr>
          </tbody>
        </table>
      </div>
      <p>Both searches ultimately certify descent for {covered:,} of {total_classes:,} odd residue classes modulo 2<sup>{SEARCH_DEPTH}</sup>. Halving-first reached that coverage with {improvement:.1%} fewer checks. Each certificate covers all integers greater than 1 in its class.</p>
      <figure><img src="descent-search-comparison.png" loading="lazy" alt="Coverage by prefix-check budget and the difference between two search orders"></figure>
      <p><a href="descent-search-comparison.png" download>Download PNG</a> · <a href="coverage-by-budget.csv" download>Download exact coverage by budget</a> · <a href="descent-certificates.csv" download>Download exact descent certificates</a></p>
    </article>"""

    statuses = write_certificates(output, VALUATION_CAP)
    write_phase_diagram(output)
    valuation = f"""
    <article class="card text-card research-card" id="valuation-certificates">
      <h2>Odd-only valuation certificates</h2>
      <p>Each odd-only step applies 3n + 1 and divides out every factor of 2. A prescribed word of K valuations with sum R determines exactly one class modulo 2<sup>R+1</sup>. Here B is the additive offset in the K-step affine formula.</p>
      <p class="formula">3<sup>K</sup>n + B ≡ 2<sup>R</sup> (mod 2<sup>R+1</sup>)<br>Endpoint descent holds exactly when (2<sup>R</sup> − 3<sup>K</sup>)n &gt; B.</p>
      <p>The generated table contains {statuses.total():,} valuation words with R ≤ {VALUATION_CAP:,}. Of those, {statuses['all_realizers_above_one']:,} certify endpoint descent for every start greater than 1 in their class. Classes from words of different lengths can overlap.</p>
      <p>The orbit from 165 illustrates the additive term. At odd-only step 17, 2<sup>27</sup> &gt; 3<sup>17</sup>, yet the endpoint is 167. This orbit already reached 31 at step one. <a href="https://www.preprints.org/manuscript/202401.0227">Example in the literature</a></p>
      <figure><img src="valuation-phase-diagram.png" loading="lazy" alt="Phase diagram of sufficient endpoint descent thresholds over odd-only steps and cumulative valuation"></figure>
      <p><a href="valuation-phase-diagram.png" download>Download PNG</a> · <a href="valuation-certificates.csv" download>Download all certificates</a> · <a href="valuation-examples.csv" download>Download worked examples</a> · <a href="valuation-phase-bounds.csv" download>Download exact phase bounds</a></p>
    </article>"""
    return comparison, valuation


def write_page(
    output: Path, seed: int, end: int, step_limit: int,
    result: tuple[int, int, int | None], first: Prefix | None,
    prefix: list[Prefix],
) -> None:
    search_comparison, valuation_analysis = research_sections(output)
    total, observed, longest = result
    last = end if end % 2 else end - 1
    range_result = f"First descent was observed for {observed:,} of {total:,} starts within {step_limit:,} steps."
    if longest is not None:
        range_result += f" The longest observed first descent took {longest:,} steps."
    descent_result = "The budget ended without a strict descent." if seed > 1 else "The starting value 1 has no smaller positive iterate."
    if first:
        parity_exponent = prefix[first.step - 1].even_steps + 1
        descent_result = (
            f"The sequence from {seed:,} first falls below its start at step {first.step:,}, "
            f"where the value is {first.value:,}. For the same {first.step:,}-step parity prefix, "
            f"strict descent requires an integer start of at least {first.minimum_start:,}. "
            f"The positive starts that share this prefix satisfy "
            f"n ≡ {seed % (2 ** parity_exponent):,} (mod 2<sup>{parity_exponent}</sup>)."
        )

    page = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Research figures | Collatz Experiment Lab</title>
  <link rel="stylesheet" href="../../style.css">
  <style>
    figure {{ margin: 18px 0 12px; }}
    figure img {{ display: block; width: 100%; height: auto; }}
    .research-card + .research-card {{ margin-top: 18px; }}
    .figure-links {{ display: flex; flex-wrap: wrap; gap: 8px 18px; margin-top: 14px; }}
    .formula {{ padding: 10px 14px; background: #f5f4fb; line-height: 1.7; }}
    .research-footer {{ margin: 24px 0; }}
  </style>
</head>
<body>
  <main class="shell text-page">
    <p><a href="../../">Interactive lab</a> · <a href="../">Python results</a></p>
    <div class="page-intro">
      <h1>Collatz research figures</h1>
      <p>Elemasetty Uday Kiran · Exact arithmetic, descent certificates and reproducible experiments</p>
      <div class="figure-links" aria-label="Figure links">
        <a href="#stopping-times">Stopping times</a>
        <a href="#residue-classes">Residue classes</a>
        <a href="#affine-threshold">Affine threshold</a>
        <a href="#search-comparison">Search comparison</a>
        <a href="#valuation-certificates">Valuation certificates</a>
      </div>
    </div>
    <article class="card text-card research-card" id="stopping-times">
      <h2>Stopping times for starts 1–1,000</h2>
      <p>In the reference run, all 1,000 starting values reached 1 within the 2,000-step limit. The longest time to 1 was 178 steps from 871. The longest first descent took 132 steps from 703.</p>
      <figure><img src="../../reference/stopping-times.png" alt="Two-panel scatter plot of time to 1 and first descent for starting integers 1 through 1,000"></figure>
      <p><a href="../../reference/stopping-times.png" download>Download PNG</a> · <a href="../../reference/stopping-times.csv" download>Download exact stopping-time data</a></p>
    </article>
    <article class="card text-card research-card" id="residue-classes">
      <h2>First descent by residue class</h2>
      <p>Each heatmap cell gives the share of sampled odd starts in a residue class modulo {MODULUS} that fell below their starting value by iteration k. The sample covers odd integers from 3 to {last:,}. {range_result}</p>
      <p>For any n &gt; 1 with n ≡ 1 (mod 4), the first three steps are odd, even, even. The first two iterates exceed n, and the third is (3n + 1)/4 &lt; n. This explains the sharp transition at step 3 in the corresponding rows when those classes are sampled.</p>
      <figure><img src="descent-by-residue.png" alt="Heatmap of cumulative first descents by odd residue class and iteration budget"></figure>
      <p><a href="descent-by-residue.png" download>Download PNG</a> · <a href="descent-by-residue.csv" download>Download counts and fractions</a></p>
    </article>
    <article class="card text-card research-card" id="affine-threshold">
      <h2>Exact descent threshold</h2>
      <p>For a fixed parity prefix, the iterate has the form (a n + b) / d. When d &gt; a, strict descent holds for starts with that prefix that satisfy (d − a)n &gt; b. The plot shows the smallest integer allowed by this inequality and compares it with the chosen start. The shaded intervals have d ≤ a, so there is no finite descent threshold for those prefixes. {descent_result}</p>
      <figure><img src="affine-descent-threshold.png" alt="Affine slope and exact descent threshold by iteration"></figure>
      <p><a href="affine-descent-threshold.png" download>Download PNG</a> · <a href="affine-descent-threshold.csv" download>Download exact coefficients</a></p>
    </article>
    {search_comparison}
    {valuation_analysis}
    <p class="notice">Finite experiments and depth-limited certification describe the stated domains. Universal convergence remains open.</p>
    <footer class="research-footer">© 2026 Elemasetty Uday Kiran · <a href="https://github.com/Elemasetty-collab/collatz-experiment-lab">Source and reproduction commands</a></footer>
  </main>
</body>
</html>
"""
    (output / "index.html").write_text(page, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=positive_integer, default=27)
    parser.add_argument("--range-end", type=positive_integer, default=10_000)
    parser.add_argument("--step-limit", type=positive_integer, default=2000)
    parser.add_argument("--output", type=Path, default=Path("collatz-lab/results/research"))
    args = parser.parse_args()
    if not 3 <= args.range_end <= 10_000:
        parser.error("enter a range end from 3 through 10,000")
    if args.step_limit > 5000:
        parser.error("enter a step limit of at most 5,000")

    args.output.mkdir(parents=True, exist_ok=True)
    result = residue_heatmap(args.output, args.range_end, args.step_limit)
    prefix = prefixed_trajectory(args.seed, args.step_limit)
    first = affine_threshold(args.output, args.seed, prefix)
    write_page(args.output, args.seed, args.range_end, args.step_limit, result, first, prefix)
    print(f"Saved the research gallery, figures and exact CSV data in {args.output}")


if __name__ == "__main__":
    main()
