# Collatz Experiment Lab

Explore an individual Collatz orbit, compare stopping times across a range, and reproduce every reference figure with Python. The interactive lab computes exact trajectories in the browser and exports plots as PNGs and data as CSVs.

[Open the interactive lab](https://elemasetty-collab.github.io/collatz-experiment-lab/) · [Read the technical report](docs/technical-report.md)

## Stopping times for starts 1–1,000

![Two-panel scatter plot of time to 1 and first descent for starting integers 1 through 1,000](collatz-lab/reference/stopping-times.png)

One step is one application of the original Collatz rule. The upper panel shows the total number of steps to reach 1. The lower panel shows the first step at which an orbit falls below its starting value. The start 1 has a total stopping time of zero and no first descent.

| Reference run | Result |
| --- | --- |
| Starting values that reached 1 within the 2,000-step limit | 1,000 of 1,000 |
| Longest observed time to 1 | 178 steps from 871 |
| Longest observed first descent | 132 steps from 703 |

[Download the exact stopping-time data](collatz-lab/reference/stopping-times.csv)

## Research figures

- **Residue-class heatmap.** Each cell gives the share of sampled odd starts in one class modulo 64 that fell below their starting value by a given iteration. All 4,999 sampled starts first descended by step 132. For `n > 1` in the residue class `n ≡ 1 (mod 4)`, the first two iterates exceed `n`, and the third is `(3n + 1)/4 < n`. This explains the step-3 transition in the corresponding rows. [Figure](collatz-lab/reference/descent-by-residue.png) · [CSV](collatz-lab/reference/descent-by-residue.csv)
- **Affine descent threshold.** For each parity prefix along the trajectory from 27, the figure compares the seed with the threshold for strict descent among starts sharing that prefix. At step 96, the value falls to 23. The CSV records the exact coefficients behind the plotted bounds. [Figure](collatz-lab/reference/affine-descent-threshold.png) · [CSV](collatz-lab/reference/affine-descent-threshold.csv)

## Reproduce and explore

Run these commands from the project root with Python 3.12.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python experiments/run_collatz_experiments.py \
  --start 27 --range-start 1 --range-end 1000 --step-limit 2000
python -m experiments.research_figures.generate \
  --seed 27 --range-end 10000 --step-limit 2000
python -m http.server 8000 --directory collatz-lab
```

Open [the local lab](http://localhost:8000/) while the server is running. Use **Single integer** or **Range** to run an experiment, **Python results** for the numerical baseline, and **Research figures** for the gallery. The Python runners write PNGs, CSVs and HTML to `collatz-lab/results/`.

## Repository layout

| Path | Contents |
| --- | --- |
| [collatz-lab/](collatz-lab/) | Interactive lab and published site |
| [collatz-lab/reference/](collatz-lab/reference/) | Figures and exact data from the reference runs |
| [experiments/run_collatz_experiments.py](experiments/run_collatz_experiments.py) | Trajectories, stopping times and baseline plots |
| [experiments/research_figures/generate.py](experiments/research_figures/generate.py) | Residue-class heatmap and exact affine descent analysis |
| [Pages workflow](.github/workflows/pages.yml) | Runs both Python experiments and publishes the lab to GitHub Pages |

## Publish on GitHub Pages

In the GitHub repository, set **Settings → Pages → Build and deployment → Source** to **GitHub Actions**. Open the [Publish Collatz Lab workflow](https://github.com/Elemasetty-collab/collatz-experiment-lab/actions/workflows/pages.yml) to run the initial deployment and check its status. Subsequent pushes to `main` regenerate the reports and publish the site.

## Mathematical scope

The range results describe the starts and step limits recorded in the data. A capped run leaves its unobserved times blank. The exact affine inequality applies to starts sharing the specified parity prefix. The Collatz conjecture concerns every positive starting integer. The lab's AI/ML tab presents proposed experiments.
