# `no-big-claims/lean-gm-covers`

Pure-Mathlib Lean `v4.34.1` formalization (3,333 lines, zero external proof libraries, zero `sorry`, axioms `[propext, Classical.choice, Quot.sound]`) of:

1. **`GmCovers/Covers.lean`** — Dedekind domain / DVR discriminant & different-ideal unramifiedness criteria and **Hermite–Minkowski on $\mathbb{P}^1_k$** (`GmCovers.hermite_minkowski_P1`): over an algebraically closed field $k$ of characteristic $0$, every finite extension $E / k(X)$ unramified at all primes of $k[X]$ and at $\infty$ satisfies $[E : k(X)] = 1$.
2. **`GmCovers/Abhyankar.lean`** — **Abhyankar's lemma for unramified $\mathbb{G}_m$-covers** (`GmCovers.abhyankar_gm_cover`): over an algebraically closed field $k$ of characteristic $0$, every finite extension $F / k(X)$ unramified away from $\{0, \infty\}$ embeds into $k(X)$ over $k$ sending $X \mapsto X^m$ for some $m \ge 1$.

## Verify
```sh
lake exe cache get
./scripts/verify.sh
```
