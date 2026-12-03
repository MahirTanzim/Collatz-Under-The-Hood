# Collatz Under the Hood

## Collatz Conjecture (\(3n + 1\)) — Computational Exploration

A research and experimentation repository dedicated to exploring the **Collatz conjecture**, also known as the **\(3n + 1\) problem** or the **hailstone sequence**. This project focuses on efficient sequence computation, stopping-time analysis, overflow-safe implementations, and trajectory visualization using Python and Modern Fortran.

---

## Overview

Introduced by Lothar Collatz in 1937, the conjecture asks whether repeatedly applying two simple arithmetic operations to any positive integer \(n\) will eventually reach \(1\).

The Collatz function is defined as:

$$
f(n) =
\begin{cases}
\frac{n}{2}, & \text{if } n \equiv 0 \pmod{2}, \\
3n + 1, & \text{if } n \equiv 1 \pmod{2}.
\end{cases}
$$

Starting from any positive integer, repeatedly applying this function generates a sequence. The conjecture states that every such sequence eventually reaches \(1\), after which it enters the cycle:

$$
1 \rightarrow 4 \rightarrow 2 \rightarrow 1
$$

Despite its simple definition, the conjecture remains an open mathematical problem.

---

## Key Research Areas

- **Stopping Time and Total Stopping Time:** Measuring the number of iterations required for a sequence to fall below its starting value (stopping time) or reach \(1\) (total stopping time).
- **Peak Excursion Analysis:** Tracking the maximum intermediate value reached during a trajectory. For example, the sequence starting at \(27\) reaches a peak of \(9{,}232\) before reaching \(1\) after \(111\) iterations.
- **High-Throughput Range Verification:** Evaluating large ranges of starting values using 64-bit integer arithmetic (`int64` in Fortran), memoization, and parallel iteration with Fortran's `do concurrent` construct.
- **Trajectory and Tree Visualization:** Visualizing hailstone trajectories on linear and logarithmic scales, plotting stopping-time distributions, and exploring reverse Collatz graphs.

---

## Roadmap

- [x] Basic single-number sequence tracer in Python and Modern Fortran (`int64`)
- [x] CSV export pipeline and Matplotlib trajectory plotter
- [x] Memoized range scanner for record-breaking stopping times up to \(10^4\)
- [ ] Memoized range scanner for record-breaking stopping times up to \(10^7\)
- [ ] Parallel range evaluation using Fortran's `do concurrent`
- [ ] Arbitrary-precision arithmetic using `BigInteger` or GMP for extreme starting values
- [ ] Stopping-time distribution analysis and reverse Collatz tree visualizations

---

## References and Further Reading

1. Lagarias, J. C. (1985). *The \(3x + 1\) Problem and Its Generalizations*. **The American Mathematical Monthly**.
2. Tao, T. (2019). *Almost all orbits of the Collatz map attain almost bounded values*. **Forum of Mathematics, Pi**.
3. Barina, D. (2020). *Convergence verification of the Collatz problem*. **The Journal of Supercomputing**.

---

## Disclaimer

Computational verification over finite ranges does not constitute a proof of the Collatz conjecture for all positive integers. The conjecture remains unproven.
