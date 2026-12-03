import matplotlib.pyplot as plt


def get_collatz_sequence(n):
    if n <= 0:
        raise ValueError("Please enter a positive integer.")

    sequence = [n]
    while n != 1:
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        sequence.append(n)
    return sequence


def plot_collatz(start_n):
    seq = get_collatz_sequence(start_n)
    steps = list(range(len(seq)))

    peak_val = max(seq)
    peak_step = seq.index(peak_val)

    plt.figure(figsize=(10, 5))
    plt.plot(
        steps,
        seq,
        marker="o",
        markersize=4,
        linewidth=1.5,
        color="#2563eb",
        label=f"n = {start_n}",
    )

    # Highlight the peak value
    plt.scatter([peak_step], [peak_val], color="#dc2626", zorder=5, s=60)
    plt.annotate(
        f"Peak: {peak_val:,} (Step {peak_step})",
        xy=(peak_step, peak_val),
        xytext=(peak_step + 4, peak_val * 0.92),
        arrowprops=dict(arrowstyle="->", color="#dc2626"),
        fontsize=10,
        fontweight="bold",
        color="#dc2626",
    )

    plt.title(
        f"Collatz Hailstone Trajectory for n = {start_n} ({len(seq) - 1} Steps)",
        fontsize=13,
    )
    plt.xlabel("Step", fontsize=11)
    plt.ylabel("Value", fontsize=11)
    plt.grid(True, linestyle="--", alpha=0.5)
    plt.tight_layout()
    plt.show()


if __name__ == "__main__":
    plot_collatz(27)
