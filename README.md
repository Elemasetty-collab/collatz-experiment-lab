# Collatz Experiment Lab

**Start with 27. Its sequence climbs to 9,232 and takes 111 steps to reach 1. Start with 28, and it reaches 1 in just 18 steps.** What makes two neighboring integers behave so differently?

This lab explores that question through exact integer trajectories, stopping-time plots, and reproducible Python experiments. Try a starting number or a range in your browser, then download the plot as a PNG or the data as a CSV.

[**Open the interactive lab**](https://elemasetty-collab.github.io/collatz-experiment-lab/) · [Research figures](https://elemasetty-collab.github.io/collatz-experiment-lab/results/research/) · [Reproduce with Python](#reproduce-with-python)

## The Collatz rule

For a positive integer $n$, divide by two if it is even. If it is odd, multiply by three and add one. Each application counts as one step.

$$
T(n)=
\begin{cases}
n/2, & n \text{ even},\\
3n+1, & n \text{ odd}.
\end{cases}
$$

For example, starting from 6 gives $6 \to 3 \to 10 \to 5 \to 16 \to 8 \to 4 \to 2 \to 1$.

The **Collatz conjecture** says that this process eventually reaches 1 for every positive integer. It remains open. The lab records what happens for specific starting values and within a stated step limit.

## Why measure when a trajectory drops?

There are two useful questions to ask about each start. Here $T^k(n)$ is the value after $k$ steps, with $T^0(n)=n$.

| Measure | Definition | For $n=27$ |
| --- | --- | --- |
| Total stopping time | Earliest $k\geq 0$ for which $T^k(n)=1$ | 111 steps |
| First descent | Earliest $k\geq 1$ for which $T^k(n)<n$ | 96 steps, reaching 23 |

First descent matters because a proof that every $n>1$ eventually falls below its starting value would prove the conjecture by strong induction. Once an orbit reaches a smaller positive integer, the induction hypothesis gives a path from that value to 1. At the start $n=1$, the total stopping time is zero and first descent is undefined.

## What the plots show

![Two-panel scatter plot showing time to 1 and first descent for starting integers 1 through 1,000](https://raw.githubusercontent.com/Elemasetty-collab/collatz-experiment-lab/3cb1641ea44d295cead70cade20879218c13d401/collatz-lab/reference/stopping-times.png)

Both x-axes show the starting integer. The upper panel shows time to 1 and the lower panel shows first descent. The scan used a **2,000-step limit per start**.

| Reference run | Observed result |
| --- | --- |
| Starts that reached 1 within the limit | 1,000 of 1,000 |
| Longest time to 1 | 178 steps from 871 |
| Longest first descent | 132 steps from 703 |

[Download the stopping-time CSV](collatz-lab/reference/stopping-times.csv)

### Descent by residue class

The heatmap groups odd starts from 3 to 9,999 by their remainder modulo 64. Each cell shows the fraction in that class that had descended by the indicated step. All 4,999 sampled starts first descended by step 132. One band has an exact explanation. For $n>1$ with $n\equiv 1\pmod 4$, the first two iterates exceed $n$ and $T^3(n)=(3n+1)/4<n$.

[Heatmap](collatz-lab/reference/descent-by-residue.png) · [CSV](collatz-lab/reference/descent-by-residue.csv)

### Exact descent along a parity prefix

Fix the odd and even decisions in the first $k$ steps. If the prefix has $o_k$ odd steps and $e_k$ even steps, the iterate for any start sharing that prefix has the form

$$
T^k(n)=\frac{3^{o_k}n+b_k}{2^{e_k}},
\qquad
T^k(n)<n \iff (2^{e_k}-3^{o_k})n>b_k.
$$

The offset $b_k$ is determined by the order of the steps. The figure follows the prefixes from 27 and shows the minimum integer allowed by the inequality wherever a finite threshold exists. At step 96, the threshold is 9 and the orbit from 27 first descends to 23. The threshold applies to starts that follow the same prefix.

[Affine descent figure](collatz-lab/reference/affine-descent-threshold.png) · [Exact coefficients](collatz-lab/reference/affine-descent-threshold.csv)

## Reproduce with Python

From the repository root, run the following with Python 3.12.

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

The Python commands write PNGs, CSVs and HTML to `collatz-lab/results/`. With the server running, open the local lab and select **Python results** or **Research figures**. [Open the local lab](http://localhost:8000/)

| Path | Contents |
| --- | --- |
| [collatz-lab/](collatz-lab/) | Interactive browser lab |
| [collatz-lab/reference/](collatz-lab/reference/) | Reference figures and underlying CSVs |
| [experiments/run_collatz_experiments.py](experiments/run_collatz_experiments.py) | Exact trajectories, stopping times and baseline plots |
| [experiments/research_figures/generate.py](experiments/research_figures/generate.py) | Residue-class heatmap and affine descent analysis |
| [Pages workflow](.github/workflows/pages.yml) | Regenerates the reports and deploys the site |

## How to interpret the results

A time in the CSV remains blank when the run ends before the corresponding event or the measure is undefined. Each reported count depends on the sampled range and step limit. The residue-class identity and affine inequality are exact under their stated conditions. The AI/ML section presents proposed experiments for future comparison with the exact numerical baseline.

## Publish on GitHub Pages

In repository settings, go to **Pages → Build and deployment → Source** and select **GitHub Actions**. You can start the deployment manually and see its status from the workflow page. Subsequent pushes to `main` regenerate the reports and publish the site. [Publish Collatz Lab workflow](https://github.com/Elemasetty-collab/collatz-experiment-lab/actions/workflows/pages.yml)
