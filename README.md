# Collatz Experiment Lab

**Start with 27. Its sequence climbs to 9,232 and takes 111 steps to reach 1. Start with 28, and it reaches 1 in just 18 steps.** What makes two neighboring integers behave so differently?

This lab explores that question through exact integer trajectories, stopping-time plots, and reproducible Python experiments. Try a starting number or a range in your browser, then download the plot as a PNG or the data as a CSV.

[**Open the interactive lab**](https://elemasetty-collab.github.io/collatz-experiment-lab/) · [Research figures](https://elemasetty-collab.github.io/collatz-experiment-lab/results/research/) · [Reproduce with Python](#reproduce-with-python)

The interactive links open the published GitHub Pages site. If the site is still deploying, browse the [lab source](collatz-lab/index.html) and [reference figures](collatz-lab/reference/) here. The [publishing workflow](.github/workflows/pages.yml) builds the site from the default branch.
## Research Summary

**Researcher and Developer · Elemasetty Uday Kiran**

**Project** — Collatz Experiment Lab  
**Research Area** — Mathematical Investigation and Formal Verification  
**Release** — v0.1.0  
**Date** — December 2026

### Research Objective

This independent research project investigates the Collatz Conjecture using mathematical analysis, computational experiments, and formal verification in Lean 4.

The objective is to understand the conditions under which Collatz trajectories descend below their starting values and to investigate whether these conditions can support a universal mathematical proof.

### Work Completed

The project includes the following research contributions.

- **Mathematical formulation** — Defined the Collatz transformation, iterative trajectories, stopping times, and descent conditions.
- **Lean 4 formalization** — Developed machine-checked proofs for supporting mathematical results.
- **Residue-class analysis** — Established descent results for specific families of integers.
- **Strong induction** — Formalized the implication from universal descent to the full Collatz Conjecture.
- **Descent certificates** — Developed a framework for verifying specific descent certificates.
- **Odd-path analysis** — Investigated relationships between odd transitions, powers of two, and descent.
- **Coefficient analysis** — Studied the relationship between coefficient contraction and actual trajectory descent.
- **Python experiments** — Implemented reproducible numerical experiments for trajectory and stopping-time analysis.
- **Interactive laboratory** — Developed a browser-based platform for exploring Collatz trajectories and research figures.
- **Research archiving** — Published the software release on Zenodo for citation and reproducibility.

### Principal Mathematical Reduction

Let $T$ denote the ordinary Collatz transformation.

A sufficient condition for the Collatz Conjecture is

$$
\forall n>1,\quad \exists k\geq 1:\ T^k(n)<n.
$$

The project formalizes the reduction of this condition to integers satisfying

$$
n\equiv 3\pmod{4}.
$$

The remaining mathematical objective is to establish

$$
\forall n\equiv 3\pmod{4},\quad
\exists k\geq 1:\ T^k(n)<n.
$$

A proof of this universal statement would establish the Collatz Conjecture through the existing strong-induction argument.

The implication has been formalized in Lean 4. The universal hypothesis remains unproved.

The implication has been formalized in Lean 4. The universal hypothesis remains unproved.

### Computational Results

Reported experiments include the following.

| Experiment | Result |
| --- | --- |
| Descent certificates up to 1,000 | 250 of 250 tested starts certified in the class 3 mod 4 |
| Extended analysis up to 100,000 | 25,000 starts tested |
| Unresolved starts in extended analysis | 0 |
| Maximum observed shortcut crossing steps | 135 |
| Lean certificate soundness | Machine-checked supporting theorem |

These findings apply to the tested inputs and experimental limits.

### Current Research Status

The project contains formalized supporting results, conditional mathematical reductions, and reproducible computational experiments.

The full Collatz Conjecture remains unproved. Establishing universal descent is the principal outstanding objective of this investigation.

### Future Research

Further investigation will focus on

- Universal descent conditions.
- Symbolic parity sequences.
- General residue-class coverage.
- Bounds on trajectory growth.
- Mathematical certificate construction.
- Formal verification of any proposed universal argument.

### Research Resources

- [GitHub Repository](https://github.com/Elemasetty-collab/collatz-experiment-lab)
- [Interactive Collatz Laboratory](https://elemasetty-collab.github.io/collatz-experiment-lab/)
- [Zenodo Research Archive](https://doi.org/10.5281/zenodo.25668557)

### Citation

If you use this software or its research materials, please cite the project using the information provided in CITATION.cff or the Zenodo archive.

**Elemasetty, Uday Kiran. (2026). Collatz Experiment Lab. Version v0.1.0. Zenodo.**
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

![Two-panel scatter plot showing time to 1 and first descent for starting integers 1 through 1,000](collatz-lab/reference/stopping-times.png)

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

**Lean-checked certificate.** Every start $n\equiv27\pmod{2^{59}}$ is below its starting value after 96 ordinary steps. For any nonnegative integer $q$, the proof checks $T^{96}(27+2^{59}q)=23+3^{37}q$. To recheck it with Lean 4, run `lean lean/CollatzDescent27.lean` from the repository root. [Lean proof source](lean/CollatzDescent27.lean)

## Research results

### Exact descent under a fixed search budget

Both strategies evaluate the same affine inequality for each class, with a depth limit of 20 shortened steps. A shortened step is $n/2$ on an even input and $(3n+1)/2$ on an odd input. Halving-first gives the even branches priority within each depth.

| Search order | Coverage after 50,000 checks | Checks to reach final coverage |
| --- | ---: | ---: |
| Standard breadth-first | 94.58% | 63,214 |
| Halving-first breadth-first | 94.79% | 38,407 |

**Computationally verified.** Both orders ultimately cover 496,960 of 524,288 odd residue classes modulo $2^{20}$. Halving-first reaches that coverage with **39.2% fewer prefix checks** in this experiment. The exact inequality certifies all starts greater than 1 in each covered class.

[Live comparison and downloadable certificates](https://elemasetty-collab.github.io/collatz-experiment-lab/results/research/#search-comparison)

### Odd-only valuation certificates

For odd starts, let $U(n)=(3n+1)/2^{v_2(3n+1)}$ and fix a word of $K$ positive valuations with cumulative sum $R$. Write $B$ for the affine additive term of that word. Every start realizing the word lies in the unique class

$$
3^K n+B\equiv 2^R\pmod{2^{R+1}}.
$$

**Exact identity.** The congruence fixes the terminal quotient as odd. The affine recurrence propagates the condition backward to all earlier valuations. Within that residue class, the endpoint descends exactly when $(2^R-3^K)n>B$.

[Valuation phase diagram](https://elemasetty-collab.github.io/collatz-experiment-lab/results/research/valuation-phase-diagram.png) · [Diagram generator](experiments/valuation_certificates.py)

**Computationally verified.** The tests check all 65,535 valuation words with $R\leq16$ against the odd residues modulo $2^{17}$. The plotted threshold uses a sharp upper bound on the additive term for fixed $K$ and $R$. The exact certificate table records the residue, modulus, affine coefficients, and first eligible start for each word.

[Live valuation results and CSVs](https://elemasetty-collab.github.io/collatz-experiment-lab/results/research/#valuation-certificates)

## Reproduce with Python

From the repository root, run the following with Python 3.12.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m unittest discover -s experiments -v
python experiments/run_collatz_experiments.py \
  --start 27 --range-start 1 --range-end 1000 --step-limit 2000
python -m experiments.research_figures.generate \
  --seed 27 --range-end 10000 --step-limit 2000
python -m http.server 8000 --directory collatz-lab
```

| Path | Contents |
| --- | --- |
| [collatz-lab/](collatz-lab/) | Interactive browser lab |
| [collatz-lab/reference/](collatz-lab/reference/) | Reference figures and underlying CSVs |
| [experiments/run_collatz_experiments.py](experiments/run_collatz_experiments.py) | Exact trajectories, stopping times and baseline plots |
| [experiments/research_figures/generate.py](experiments/research_figures/generate.py) | Residue-class heatmap and affine descent analysis |
| [experiments/run_descent_search.py](experiments/run_descent_search.py) | Breadth-first search for exact descent certificates |
| [experiments/compare_descent_search.py](experiments/compare_descent_search.py) | Equal-budget comparison of two search orders |
| [experiments/valuation_certificates.py](experiments/valuation_certificates.py) | Exact valuation words, additive bounds and phase diagram |
| [Pages workflow](.github/workflows/pages.yml) | Regenerates the reports and deploys the site |

## How to interpret the results

A time in the stopping-time CSV remains blank when the run ends before the corresponding event or the measure is undefined. **Unresolved.** Universal convergence remains open. The AI/ML section presents proposals for future comparison with the exact numerical baseline.

## Publish on GitHub Pages

In repository settings, go to **Pages → Build and deployment → Source** and select **GitHub Actions**. You can start the deployment manually and see its status from the workflow page. Subsequent pushes to the default branch regenerate the reports and publish the site. [Publish Collatz Lab workflow](https://github.com/Elemasetty-collab/collatz-experiment-lab/actions/workflows/pages.yml)

## Copyright

© 2026 Elemasetty Uday Kiran.
