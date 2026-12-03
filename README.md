# Collatz Under the Hood

# Collatz Conjecture (\(3n + 1\)) — Computational Exploration

A research and experimentation repository dedicated to studying the **Collatz conjecture** (also known as the \(3n + 1\) problem or hailstone sequence). This project focuses on high-performance sequence computation, stopping-time analysis, overflow-safe implementations, and trajectory visualization.

---

## Overview

Introduced by Lothar Collatz in 1937, the conjecture asks whether repeating two simple arithmetic operations on any positive integer \(n\) will always eventually reach \(1\):

\[f(n) = \begin{cases} n / 2 & \text{if } n \equiv 0 \pmod{2} \\  3n + 1 & \text{if } n \equiv 1 \pmod{2} \end{cases}\]

Once a sequence reaches \(1\), it enters the trivial cycle \(1 \rightarrow 4 \rightarrow 2 \rightarrow 1\).

---

## Key Research Areas

* **Stopping Time & Total Stopping Time:** Measuring how many iterations it takes for a starting value $n$ to drop below $n$ (stopping time) or reach $1$ (total stopping time).
* **Peak Excursion Analysis:** Tracking maximum intermediate values reached before convergence (e.g., $n = 27$ peaks at $9,232$ in $111$ steps; $n = 113,383$ peaks above $2.4 \times 10^9$).
* **High-Throughput Range Verification:** Using 64-bit integer arithmetic (`int64` / `long`), memoization, and parallel loops (`do concurrent` in Fortran) to analyze large intervals efficiently.
* **Trajectory & Tree Visualization:** Plotting individual hailstone trajectories on linear/logarithmic scales, stopping-time scatter plots, and reverse Collatz directed graphs.

---

## Roadmap

- [x] Basic single-number sequence tracer in Python and Modern Fortran (`int64`)
- [x] CSV export pipeline and Matplotlib hailstone trajectory plotter
- [x] Memoized range scanner for record-breaking stopping times up to $10^4$
- [ ] Memoized range scanner for record-breaking stopping times up to $10^7$
- [ ] Parallel range evaluation using Fortran `do concurrent`
- [ ] Arbitrary-precision (`BigInteger` / GMP) verification for extreme starting values
- [ ] Stopping-time distribution and reverse Collatz tree visualizations

---

## References & Further Reading

* Lagarias, J. C. (1985). *The $3x + 1$ Problem and Its Generalizations*. The American Mathematical Monthly.
* Tao, T. (2019). *Almost all orbits of the Collatz map attain almost bounded values*. Forum of Mathematics, Pi.
* Barina, D. (2020). *Convergence verification of the Collatz problem*. The Journal of Supercomputing.

---

