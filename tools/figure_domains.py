#!/usr/bin/env python3
"""Figure of Section 3: the domains D(b,n) for b = 1.3, 0.4 and 0.03."""
import pathlib
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
plt.rcParams.update({"font.family": "serif", "font.serif": ["Latin Modern Roman", "CMU Serif", "DejaVu Serif"],
                     "mathtext.fontset": "cm", "font.size": 9, "pdf.fonttype": 42})
BLUE, INK, GRID = "#2a78d6", "#333333", "#e4e4e4"
def I(b, n):
    x = 0.0
    for _ in range(n): x = b**x
    return x
fig, axs = plt.subplots(1, 3, figsize=(6.4, 2.6))
N = 14
for ax, b, top in zip(axs, (1.3, 0.4, 0.03), (2.4, 1.2, 1.2)):
    ax.set_axisbelow(True); ax.grid(axis="y", color=GRID, lw=.6)
    for n in range(1, N+1):
        lo, hi = (I(b, n-1), None) if (b > 1 or n == 1) else sorted((I(b, n-2), I(b, n-1)))
        if hi is None:
            ax.annotate("", (n, top*.985), (n, lo), arrowprops=dict(arrowstyle="-|>", color=BLUE, lw=2, shrinkA=0, shrinkB=0, mutation_scale=7))
        else: ax.plot([n, n], [lo, hi], color=BLUE, lw=2.6, solid_capstyle="butt")
    lim = {1.3: [(I(b, 400), r"$\alpha_b=1.4709\ldots$", -1)], 0.4: [(I(b, 400), r"$p=0.5850\ldots$", -1)],
           0.03: [(I(b, 400), r"$\alpha=0.0561\ldots$", 1), (I(b, 401), r"$\beta=0.8213\ldots$", 1)]}[b]
    for y, _, _ in lim: ax.axhline(y, color=INK, lw=.8, ls=(0, (4, 3)), zorder=0.5 if b == .4 else 3)
    ax.set_title(f"$b={b}$", fontsize=10, color=INK); ax.set_xlim(.2, N+.8); ax.set_ylim(0, top)
    ax.set_xticks([1, 4, 7, 10, 13]); ax.set_xlabel("order $n$", color=INK)
    ax.tick_params(length=0, colors=INK)
    for k in ("top", "right", "left"): ax.spines[k].set_visible(False)
    ax.spines["bottom"].set_color("#999999")
    box = dict(facecolor="white", edgecolor="none", pad=1.2)
    if b == 1.3: ax.text(N+.6, 1.30, lim[0][1], ha="right", va="top", fontsize=8.5, color=INK, bbox=box)
    if b == .4: ax.text(N+.6, .47, lim[0][1], ha="right", va="top", fontsize=8.5, color=INK, bbox=box)
    if b == .03: ax.text(N+.6, .93, lim[1][1]+"\n"+lim[0][1], ha="right", va="bottom", fontsize=8.5, color=INK, linespacing=1.5, bbox=box)
axs[0].set_ylabel("real line", color=INK)
fig.tight_layout(w_pad=1.6)
out = pathlib.Path(__file__).resolve().parent.parent/"paper"
fig.savefig(out/"domains.pdf"); fig.savefig(out/"domains.png", dpi=200)
