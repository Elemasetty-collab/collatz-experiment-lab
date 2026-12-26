"""Calculate exact Collatz trajectories and publish a reproducible static report."""

import argparse
import csv
import json
import math
from dataclasses import dataclass
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator, StrMethodFormatter

MAP_ID = "original_collatz_v1"
COLOR = "#5543cb"


@dataclass
class Trajectory:
    start: int
    steps_observed: int
    first_descent: int | None
    time_to_one: int | None
    peak: int
    values: list[int] | None

    @property
    def status(self) -> str:
        return "reached_1" if self.time_to_one is not None else "step_limit"


def calculate(start: int, limit: int, *, keep_values: bool = False) -> Trajectory:
    current = peak = start
    values = [start] if keep_values else None
    first_descent = None
    steps = 0

    while current != 1 and steps < limit:
        current = current // 2 if current % 2 == 0 else 3 * current + 1
        steps += 1
        peak = max(peak, current)
        if first_descent is None and current < start:
            first_descent = steps
        if values is not None:
            values.append(current)

    return Trajectory(
        start, steps, first_descent, steps if current == 1 else None, peak, values
    )


def write_csv(output: Path, example: Trajectory, scan: list[Trajectory], limit: int) -> None:
    with (output / "trajectory.csv").open("w", encoding="utf-8", newline="") as file:
        writer = csv.writer(file)
        writer.writerow(["map", "starting_integer", "step_limit", "status", "iteration", "value"])
        for index, value in enumerate(example.values):
            writer.writerow([MAP_ID, example.start, limit, example.status, index, value])

    with (output / "stopping-times.csv").open("w", encoding="utf-8", newline="") as file:
        writer = csv.writer(file)
        writer.writerow([
            "map", "range_start", "range_end", "step_limit", "starting_integer", "status",
            "steps_observed", "first_descent_steps", "total_stopping_steps", "peak_observed",
        ])
        for row in scan:
            writer.writerow([
                MAP_ID, scan[0].start, scan[-1].start, limit, row.start, row.status,
                row.steps_observed, row.first_descent, row.time_to_one, row.peak,
            ])


def write_figures(output: Path, example: Trajectory, scan: list[Trajectory], limit: int) -> None:
    plt.rcParams.update({
        "font.size": 11,
        "axes.labelcolor": "#182236",
        "axes.spines.top": False,
        "axes.spines.right": False,
        "axes.axisbelow": True,
        "grid.color": "#e1e6ef",
        "grid.linewidth": 0.8,
        "savefig.dpi": 240,
    })

    fig, ax = plt.subplots(figsize=(8.6, 4.2), layout="constrained")
    fig.suptitle(f"Collatz trajectory for n₀ = {example.start}", weight="bold")
    ax.set_title(
        f"Original map · {example.steps_observed:,} observed steps · limit {limit:,}", fontsize=10
    )
    iterations = range(len(example.values))
    log_values = [math.log10(value) for value in example.values]
    ax.plot(iterations, log_values, color=COLOR, linewidth=1.4)
    peak_step = example.values.index(example.peak)
    ax.scatter(peak_step, log_values[peak_step], color=COLOR, zorder=3, s=26)
    ax.set(xlabel="Iteration", ylabel="log₁₀ (value)")
    ax.xaxis.set_major_locator(MaxNLocator(integer=True))
    if example.steps_observed == 0:
        ax.set_xlim(-0.5, 0.5)
        ax.set_xticks([0])
    ax.grid(axis="y")
    fig.savefig(output / "trajectory.png")
    plt.close(fig)

    fig, axes = plt.subplots(2, 1, sharex=True, figsize=(8.6, 6.6), layout="constrained")
    first, last = scan[0].start, scan[-1].start
    use_offsets = last > 999_999
    x_label = f"Starting integer minus {first}" if use_offsets else "Starting integer"
    capped = sum(row.time_to_one is None for row in scan)
    fig.suptitle("Collatz stopping times across starting integers", weight="bold")
    axes[0].set_title(
        f"Limit {limit:,} steps per start · {capped:,} of {len(scan):,} did not reach 1 within the limit",
        fontsize=10,
    )
    for ax, name, field in zip(
        axes, ("Time to 1 (steps)", "First descent (steps)"), ("time_to_one", "first_descent")
    ):
        observed = [(row.start, getattr(row, field)) for row in scan if getattr(row, field) is not None]
        if observed:
            x = [start - first if use_offsets else start for start, _ in observed]
            ax.scatter(x, [steps for _, steps in observed], color=COLOR, s=9, alpha=0.75, linewidths=0)
        else:
            ax.text(0.5, 0.5, "No times observed within the limit", transform=ax.transAxes, ha="center")
        ax.set(xlabel=x_label, ylabel=name)
        ax.tick_params(axis="x", labelbottom=True, labelsize=11)
        ax.yaxis.set_major_locator(MaxNLocator(integer=True))
        ax.grid(axis="y")

    low, high = (0, last - first) if use_offsets else (first, last)
    axes[-1].set_xlim(low - 0.5, high + 0.5)
    if low == high:
        axes[-1].set_xticks([low])
    else:
        axes[-1].xaxis.set_major_locator(MaxNLocator(integer=True))
    axes[-1].xaxis.set_major_formatter(StrMethodFormatter("{x:,.0f}"))
    fig.savefig(output / "stopping-times.png")
    plt.close(fig)


def write_report(output: Path, example: Trajectory, scan: list[Trajectory], limit: int) -> None:
    reached = sum(row.time_to_one is not None for row in scan)
    first, last = scan[0].start, scan[-1].start
    summary = {
        "map": MAP_ID,
        "step_limit": limit,
        "trajectory": {
            "starting_integer": str(example.start),
            "status": example.status,
            "steps_observed": example.steps_observed,
            "first_descent_steps": example.first_descent,
            "total_stopping_steps": example.time_to_one,
            "peak_observed": str(example.peak),
        },
        "range": {
            "start_inclusive": str(first),
            "end_inclusive": str(last),
            "starting_integers": len(scan),
            "reached_1": reached,
            "at_step_limit": len(scan) - reached,
        },
    }
    (output / "run-summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    trajectory_result = (
        f"Reached 1 after {example.time_to_one:,} steps."
        if example.time_to_one is not None
        else f"Ran for {limit:,} steps without observing 1."
    )
    page = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Python results | Collatz Experiment Lab</title>
  <link rel="stylesheet" href="../style.css">
  <style>
    .result-figure {{ display:block; width:100%; height:auto; }}
    .result-links {{ margin: 12px 0 0; }}
  </style>
</head>
<body>
  <main class="shell text-page">
    <a href="../">Open the interactive lab</a>
    <div class="page-intro">
      <h1>Python experiment results</h1>
      <p>Original Collatz map with a {limit:,}-step limit per starting integer.</p>
    </div>
    <article class="card text-card">
      <h2>Trajectory for n₀ = {example.start:,}</h2>
      <p>{trajectory_result} The observed peak was {example.peak:,}.</p>
      <img class="result-figure" src="trajectory.png" alt="Logarithm of the Collatz value by iteration">
      <p class="result-links"><a href="trajectory.png" download>Download PNG</a> ·
      <a href="trajectory.csv" download>Download exact trajectory CSV</a></p>
    </article>
    <article class="card text-card">
      <h2>Stopping times for {first:,} through {last:,}</h2>
      <p>{reached:,} of {len(scan):,} starts reached 1 within the limit. A time that went unobserved is blank in the CSV and omitted from its plot.</p>
      <img class="result-figure" src="stopping-times.png" alt="Separate scatter plots for time to 1 and first descent">
      <p class="result-links"><a href="stopping-times.png" download>Download PNG</a> ·
      <a href="stopping-times.csv" download>Download stopping-time CSV</a> ·
      <a href="run-summary.json" download>Download run summary</a></p>
    </article>
    <p class="notice">These computations cover a finite set of starting integers. The conjecture concerns every positive integer.</p>
  </main>
</body>
</html>
"""
    (output / "index.html").write_text(page, encoding="utf-8")


def positive_integer(raw: str) -> int:
    if not raw.isascii() or not raw.isdecimal() or len(raw) > 60 or int(raw) < 1:
        raise argparse.ArgumentTypeError("enter a positive integer with up to 60 digits")
    return int(raw)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--start", type=positive_integer, default=27, help="single trajectory start")
    parser.add_argument("--range-start", type=positive_integer, default=1)
    parser.add_argument("--range-end", type=positive_integer, default=1000)
    parser.add_argument("--step-limit", type=positive_integer, default=2000)
    parser.add_argument("--output", type=Path, default=Path("collatz-lab/results"))
    args = parser.parse_args()
    if not 1 <= args.range_end - args.range_start + 1 <= 10_000:
        parser.error("enter an ascending, inclusive range of at most 10,000 starts")
    if args.step_limit > 5000:
        parser.error("enter a step limit of at most 5,000")

    example = calculate(args.start, args.step_limit, keep_values=True)
    scan = [calculate(start, args.step_limit) for start in range(args.range_start, args.range_end + 1)]
    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(args.output, example, scan, args.step_limit)
    write_figures(args.output, example, scan, args.step_limit)
    write_report(args.output, example, scan, args.step_limit)
    print(f"Saved the report, figures, and exact data in {args.output}")


if __name__ == "__main__":
    main()
