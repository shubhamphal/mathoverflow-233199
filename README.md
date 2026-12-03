# Asymptotic Collapse of a Constrained Eratosthenes Random Model of Primes (MathOverflow 233199)

Lean 4 and Mathlib (`v4.35.0-rc2`) formalization and companion 16-page AMS paper resolving
[MathOverflow question 233199](https://mathoverflow.net/questions/233199) (posed by `user45947` on
March 9, 2016, edited March 28, 2016).

## Mathematical Summary

For each positive integer `x`, let `P(y) = prod_{p <= y} p` denote the primorial over primes
`p <= y`, let

```text
C(x) = { a in {0, ..., P(floor(sqrt x)) - 1} :
           forall 1 <= n <= x, gcd(n + a, P(floor(sqrt n))) <= n }
```

denote the constrained residue sample space, and define the Eratosthenes trial-division counting
trajectory `pi_{rm_c}(x, a) = #{1 <= n <= x : gcd(n + a, P(floor(sqrt n))) = 1} - 1`. Let
`E[pi_{rm_c}(x)]` be the expectation of `pi_{rm_c}(x, a)` for `a` drawn uniformly from `C(x)`, and
let `E[pi_{rm}(x)]` be the unconstrained expectation for `a` drawn uniformly from
`{0, ..., P(floor(sqrt x)) - 1}`.

We prove unconditionally that `E[pi_{rm_c}(x)] ~ x / log x` as `x -> infinity`, strictly below the
unconstrained Mertens asymptotic `E[pi_{rm}(x)] ~ 2 * exp(-gamma) * x / log x`, and also prove
`user45947`'s uniform pointwise trajectory conjecture:

1. **Classification of the 44 eternal integer shifts** (`eternal_integer_shifts_classification`,
   `constrainedResidues_base_collapse`, `piRmc_eternal_shift_formula`): the integers `a` satisfying
   `gcd(n + a, P(floor(sqrt n))) <= n` for all `n >= 1` are precisely `a = -k` with
   `k in E = [0, 24] U [30, 48]` (`|E| = 44`); every `a in C(x)` collapses uniquely onto `-E`
   modulo `P(Q_0)` whenever `Q_0 >= 7` and `x >= P(Q_0)`; and any `a` with `P(y) | a + k`
   (`y >= floor(sqrt X)`, `X >= 55`) obeys `pi_{rm_c}(X, a) = pi(X - k) + c_k` with `c_0 = 0`.
2. **Cardinality floor, prime-square spikes, and quantitative CRT rigidity**
   (`constrainedResidues_floor_and_prime_square_spikes`,
   `constrainedResidues_asymptotic_crt_rigidity`): `|C(x)| >= 44` for every `x >= 49` and
   `|C(p^2)| >= 44 * (p - 1) + 1` for every prime `p >= 11` (so `|C(x)|` is unbounded), while an
   elementary proof of Mordell's fourth-moment Kloosterman identity
   `sum_{u, v} |K(u, v; q)|^4 = 3 * q^2 * (q - 1) * (q - 2)` and a zero-wrap odd-squarefree
   hyperbolic sieve in `(q^2, q^2 + 3 * q^{31/16})` force unique congruence `a = -k` modulo
   `P(floor(sqrt x - 2 * x^{15/32}))` for all sufficiently large `x` and all `a in C(x)`.
3. **Uniform power-saving collapse and main asymptotics** (`piRmc_uniform_power_saving_collapse`,
   `mathoverflow_233199`, `piRmc_uniform_trajectory_asymptotic`,
   `unconstrained_asymptotic_and_strict_separation`): eventually
   `|pi_{rm_c}(x, a) - pi(x)| <= 5 * x^{31/32}` for every `a in C(x)` and
   `|E[pi_{rm_c}(x)] - pi(x)| <= 5 * x^{31/32}`. Combined with self-contained proofs of the Prime
   Number Theorem (via a rectangular Newman-Zagier Tauberian contour) and Mertens' third theorem,
   this yields `E[pi_{rm_c}(x)] / (x / log x) -> 1`, uniform pointwise convergence
   `max_{a in C(x)} |pi_{rm_c}(x, a) / (x / log x) - 1| -> 0`,
   `E[pi_{rm}(x)] / (x / log x) -> 2 * exp(-gamma) > 1`, and
   `E[pi_{rm_c}(x)] / E[pi_{rm}(x)] -> exp(gamma) / 2 < 1`.

## Repository Layout

- `Mathoverflow233199.lean` -- standalone formalization (5,958 lines, 17 selective Mathlib imports,
  8 public definitions, 9 exported theorems, and 69 private helper declarations in namespace
  `Mathoverflow233199`).
- `Challenge.lean`, `Solution.lean`, `comparator.json` -- self-contained theorem-statement
  specification, solution re-export, and `comparator` configuration for all 9 exported theorems.
- `paper/mathoverflow_233199.tex`, `paper/mathoverflow_233199.pdf` -- companion 16-page AMS paper
  with line-indexed links to all formalized definitions, key intermediate lemmas, and main
  theorems.
- `formalization.yaml` -- `v0.4` formalization metadata and statement alignment table.
- `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `docbuild/` -- Lake package and
  `doc-gen4` configuration pinned to `leanprover/lean4:v4.35.0-rc2` and Mathlib `v4.35.0-rc2`.
- `scripts/`, `test/`, `.github/workflows/ci.yml` -- source hygiene checks, `formalization.yaml`
  validator and test suite, and continuous integration workflow.

## Exported Declarations

All public declarations live in namespace `Mathoverflow233199`:

| Declaration | Kind | Line | Description |
| :--- | :--- | :--- | :--- |
| `primorial` | `def` | `#L59` | Primorial `P(y) = prod_{p <= y} p` |
| `constrainedResidues` | `def` | `#L64` | Constrained residue space `C(x)` |
| `piRmc` | `def` | `#L70` | Constrained trial-division prime count `pi_{rm_c}(x, a)` |
| `expectedPiRmc` | `def` | `#L75` | Conditional expectation `E[pi_{rm_c}(x)]` over `C(x)` |
| `expectedPiRm` | `def` | `#L80` | Unconstrained expectation `E[pi_{rm}(x)]` mod `P(floor(sqrt x))` |
| `eternalShifts` | `def` | `#L85` | Set `E = [0, 24] U [30, 48]` of 44 eternal shifts |
| `IsEternalIntegerShift` | `def` | `#L89` | Global condition `gcd(n + a, P(floor(sqrt n))) <= n` for `n >= 1` |
| `shiftBias` | `def` | `#L94` | Exact finite-boundary bias constant `c_k` |
| `eternal_integer_shifts_classification` | `theorem` | `#L5759` | `|E| = 44` and exact global shift classification |
| `constrainedResidues_base_collapse` | `theorem` | `#L5767` | Unique collapse mod `P(Q_0)` for `Q_0 >= 7`, `x >= P(Q_0)` |
| `piRmc_eternal_shift_formula` | `theorem` | `#L5774` | `c_0 = 0` and `pi_{rm_c}(X, a) = pi(X - k) + c_k` |
| `constrainedResidues_floor_and_prime_square_spikes` | `theorem` | `#L5784` | `|C(x)| >= 44`, `|C(p^2)| >= 44 * (p - 1) + 1`, unboundedness |
| `constrainedResidues_asymptotic_crt_rigidity` | `theorem` | `#L5801` | Collapse mod `P(floor(sqrt x - 2 * x^{15/32}))` and gap criterion |
| `piRmc_uniform_power_saving_collapse` | `theorem` | `#L5829` | Uniform `5 * x^{31/32}` trajectory and expectation bound |
| `mathoverflow_233199` | `theorem` | `#L5839` | Main asymptotic `E[pi_{rm_c}(x)] ~ x / log x` |
| `piRmc_uniform_trajectory_asymptotic` | `theorem` | `#L5883` | Uniform pointwise trajectory convergence over `C(x)` |
| `unconstrained_asymptotic_and_strict_separation` | `theorem` | `#L5929` | `E[pi_{rm}(x)] ~ 2 * exp(-gamma) * x / log x` and ratio `exp(gamma) / 2` |

## Building and Verification

```bash
lake exe cache get
lake build
python3 scripts/check-lean-sources.py Mathoverflow233199.lean Solution.lean
ruby scripts/validate-formalization.rb formalization.yaml
ruby test/validate_formalization_test.rb
```

Every exported theorem is proved without `sorry`, `decide`, `native_decide`, heartbeat overrides,
or custom axioms, and depends only on `[propext, Classical.choice, Quot.sound]`.

## Authors and License

Authored by Shubham Milind Phal and Gemini (Google DeepMind), and released under the Apache
License, Version 2.0 (`LICENSE`).
