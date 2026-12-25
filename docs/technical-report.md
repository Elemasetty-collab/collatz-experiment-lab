# Collatz descent and stopping times

This report documents the exact computations behind the [interactive Collatz Lab](https://elemasetty-collab.github.io/collatz-experiment-lab/). It examines how quickly trajectories first fall below their starting value, how long they take to reach 1, and when a fixed sequence of even and odd steps yields an exact descent condition. The experiments reproduce known structure in the Collatz map and supply data for studying individual trajectories and residue classes. The general conjecture remains open. [Background survey](https://doi.org/10.1080/00029890.1985.11971528) · [Tao, 2022](https://doi.org/10.1017/fmp.2022.8)

## Map and measurements

For a positive integer $n$, the original Collatz map applies one operation per iteration.

$$
C(n)=
\begin{cases}
n/2, & n \text{ even},\\
3n+1, & n \text{ odd}.
\end{cases}
$$

The starting value $n_0$ is the value at iteration 0. The **first descent** occurs at the smallest $k\geq1$ with $C^k(n_0)<n_0$. The **total stopping time** is the smallest $k\geq0$ with $C^k(n_0)=1$. At $n_0=1$, the total stopping time is 0 and a first descent is undefined. The **observed peak** is the largest value in the computed trajectory, including the starting value. Both implementations use exact integers for the map. The experiment stops at 1 or at the specified step limit. The CSV leaves an unobserved time blank, including when the run hits its limit after an observed first descent.

## Reference experiments

The reference scan used a 2,000-step limit per starting integer. The two panels below use the same starting integers on the horizontal axes and different definitions of stopping time on the vertical axes.

| Measurement | Reference result |
| --- | --- |
| Starts from 1 through 1,000 reaching 1 | 1,000 of 1,000 |
| Longest total stopping time in this interval | 178 steps from 871 |
| Longest first descent in this interval | 132 steps from 703 |
| Trajectory starting at 27 | Peak 9,232, first descent to 23 at step 96, reaches 1 at step 111 |

![Time to 1 and first descent across starting integers 1 through 1,000](../collatz-lab/reference/stopping-times.png)

Each cell in the heatmap gives the fraction of starts in one odd residue class modulo 64 that first descended by step $k$. The sample contains 4,999 odd starts from 3 through 9,999. All had an observed first descent by step 132. The early bands have a direct arithmetic explanation. For $n>1$ with $n\equiv1\pmod4$, the first two iterates are $3n+1$ and $(3n+1)/2$, both above $n$. The third iterate is $(3n+1)/4<n$, so first descent occurs at exactly step 3 for every such start.

![Fraction of starts with a first descent by iteration and odd residue class](../collatz-lab/reference/descent-by-residue.png)

## Exact descent along a fixed parity prefix

For a fixed sequence of odd and even steps, the $k$th iterate has the form $(a_kn+b_k)/d_k$. The initial coefficients are $(1,0,1)$. An odd step updates $(a,b,d)$ to $(3a,3b+d,d)$, and an even step updates it to $(a,b,2d)$. The resulting strict descent condition is $(d_k-a_k)n>b_k$. When $d_k>a_k$, the integer threshold is $\lfloor b_k/(d_k-a_k)\rfloor+1$. This threshold applies only to starts that share the prefix. When $d_k\leq a_k$, the inequality has no positive integer solution because $b_k\geq0$. These iterations are shaded in the lower panel.

For the 96-step prefix from 27, the exact coefficients are $a_{96}=3^{37}$, $d_{96}=2^{59}$, and $b_{96}=1{,}100{,}931{,}843{,}921{,}811{,}423$. Substituting in the threshold formula gives 9. Every positive $n\equiv27\pmod{2^{59}}$ shares this prefix. To see why, write $n-27=q2^{59}$. After the first $j$ steps, if they have matched, the difference between the two trajectories is $q3^{o_j}2^{59-e_j}$, where $o_j$ and $e_j$ count odd and even operations. For $j<96$, $e_j\leq58$ because step 96 is the 59th even operation. The difference is therefore even, so the next parity also matches. The exact coefficient table has $a_j\geq d_j$ for every $j<96$, which excludes earlier descent within this class. Every positive start in the class is at least 27, so it exceeds the threshold and first descends at step 96.

![Affine slope and exact descent threshold with numbered iteration axes and first descent marked at step 96](../collatz-lab/reference/affine-descent-threshold.png)

## Reproduction and verification

Run the following from the repository root with Python 3.12. The first script generates the trajectory and stopping-time results. The second generates the two research figures and their coefficient and count tables.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python experiments/run_collatz_experiments.py \
  --start 27 --range-start 1 --range-end 1000 --step-limit 2000
python -m experiments.research_figures.generate \
  --seed 27 --range-end 10000 --step-limit 2000
```

Generated files appear under `collatz-lab/results/`. The committed reference files give the [stopping times](../collatz-lab/reference/stopping-times.csv), [residue counts and fractions](../collatz-lab/reference/descent-by-residue.csv), and [exact affine coefficients](../collatz-lab/reference/affine-descent-threshold.csv). The browser and Python implementations were cross-checked on the reference scan of 1,000 starts and for the 4,999 odd starts used in the heatmap. The affine runner checks the exact identity and descent inequality against direct iteration at every recorded step. The plots use numerical axis coordinates, and the CSV preserves the underlying integers.

The range scans establish finite observations. The two descent arguments apply to their stated residue classes. The conjecture asks about every positive integer, which remains open. Further work can derive and verify descent conditions for additional parity classes and use the experiments to identify cases that need a different argument.
