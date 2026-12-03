module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Finset.Interval
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import Mathlib.NumberTheory.PrimeCounting

@[expose] public section

namespace Mathoverflow233199

/-! ## Public Definitions -/

/-- The primorial `P(y) = prod_{p <= y, p prime} p`. -/
def primorial (y : ℕ) : ℕ :=
  ((Finset.Icc 1 y).filter Nat.Prime).prod id

/-- The constrained residue set `C(x)` of all `a in {0, ..., P(floor(sqrt x)) - 1}` satisfying
`gcd(n + a, P(floor(sqrt n))) <= n` for every `1 <= n <= x`. -/
def constrainedResidues (x : ℕ) : Finset ℕ :=
  (Finset.range (primorial (Nat.sqrt x))).filter fun a =>
    ∀ n ∈ (Finset.Icc 1 x : Finset ℕ), Nat.gcd (n + a) (primorial (Nat.sqrt n)) ≤ n

/-- The Eratosthenes random-model prime-counting trajectory
`pi_{rm_c}(x, a) = #{1 <= n <= x : gcd(n + a, P(floor(sqrt n))) = 1} - 1`. -/
noncomputable def piRmc (x a : ℕ) : ℝ :=
  (((Finset.Icc 1 x).filter fun n =>
    Nat.gcd (n + a) (primorial (Nat.sqrt n)) = 1).card : ℝ) - 1

/-- The expected value `E[pi_{rm_c}(x)]` under the uniform measure on `constrainedResidues x`. -/
noncomputable def expectedPiRmc (x : ℕ) : ℝ :=
  (∑ a ∈ constrainedResidues x, piRmc x a) / ((constrainedResidues x).card : ℝ)

/-- The unconstrained expected value `E[pi_{rm}(x)]` under the uniform measure on
`{0, ..., P(floor(sqrt x)) - 1}`. -/
noncomputable def expectedPiRm (x : ℕ) : ℝ :=
  (∑ a ∈ Finset.range (primorial (Nat.sqrt x)), piRmc x a) /
    (primorial (Nat.sqrt x) : ℝ)

/-- The `44`-element finite set `E = [0, 24] union [30, 48]` of eternal shift offsets. -/
def eternalShifts : Finset ℕ :=
  Finset.Icc 0 24 ∪ Finset.Icc 30 48

/-- Global integer shift admissibility: `gcd(n + a, P(floor(sqrt n))) <= n` for every `n >= 1`. -/
def IsEternalIntegerShift (a : ℤ) : Prop :=
  ∀ n : ℕ, 1 ≤ n → Int.gcd ((n : ℤ) + a) (primorial (Nat.sqrt n) : ℤ) ≤ n

/-- The exact finite-boundary shift bias `c_k` satisfying `piRmc X (-k mod P(y)) = pi(X - k) + c_k`
for every `k in eternalShifts` and every `X >= 56` with `floor(sqrt X) <= y`. -/
def shiftBias (k : ℕ) : ℤ :=
  (((Finset.Icc 1 55).filter fun n : ℕ =>
    Nat.gcd (Int.natAbs ((n : ℤ) - (k : ℤ))) (primorial (Nat.sqrt n)) = 1).card : ℤ) - 1 -
  (((Finset.Icc 1 (55 - k)).filter Nat.Prime).card : ℤ)


/-! ## Public Theorems -/

theorem eternal_integer_shifts_classification :
    eternalShifts.card = 44 ∧
    (∀ a : ℤ, IsEternalIntegerShift a ↔ ∃ k ∈ eternalShifts, a = -(k : ℤ)) := by
  sorry

theorem constrainedResidues_base_collapse {Q₀ x a : ℕ} (hQ : 7 ≤ Q₀) (hx : primorial Q₀ ≤ x)
    (ha : a ∈ constrainedResidues x) :
    ∃! k : ℕ, k ∈ eternalShifts ∧ (primorial Q₀ : ℤ) ∣ (a : ℤ) + (k : ℤ) := by
  sorry

theorem piRmc_eternal_shift_formula :
    shiftBias 0 = 0 ∧
    ∀ {X y a k : ℕ}, k ∈ eternalShifts → 55 ≤ X → Nat.sqrt X ≤ y →
      (primorial y : ℤ) ∣ (a : ℤ) + (k : ℤ) →
      piRmc X a = (Nat.primeCounting (X - k) : ℝ) + (shiftBias k : ℝ) := by
  sorry

theorem constrainedResidues_floor_and_prime_square_spikes :
    (∀ x : ℕ, 49 ≤ x → 44 ≤ (constrainedResidues x).card) ∧
    (∀ p : ℕ, p.Prime → 11 ≤ p → 44 * (p - 1) + 1 ≤ (constrainedResidues (p ^ 2)).card) ∧
    ¬ BddAbove (Set.range fun x : ℕ => (constrainedResidues x).card) := by
  sorry

theorem constrainedResidues_asymptotic_crt_rigidity :
    ∃ X₀ : ℕ, 49 ≤ X₀ ∧ ∀ x : ℕ, X₀ ≤ x →
      (∀ a ∈ constrainedResidues x, ∃! k : ℕ, k ∈ eternalShifts ∧
        (primorial ⌊Real.sqrt (x : ℝ) - 2 * (x : ℝ) ^ ((15 : ℝ) / 32)⌋₊ : ℤ) ∣
          (a : ℤ) + (k : ℤ)) ∧
      ((∀ p : ℕ, p.Prime → p ≤ Nat.sqrt x →
          (p : ℝ) ≤ Real.sqrt (x : ℝ) - 2 * (x : ℝ) ^ ((15 : ℝ) / 32)) →
        (constrainedResidues x).card = 44) := by
  sorry

theorem piRmc_uniform_power_saving_collapse :
    ∃ X₀ : ℕ, ∀ x : ℕ, X₀ ≤ x →
      (∀ a ∈ constrainedResidues x,
        |piRmc x a - (Nat.primeCounting x : ℝ)| ≤ 5 * (x : ℝ) ^ ((31 : ℝ) / 32)) ∧
      |expectedPiRmc x - (Nat.primeCounting x : ℝ)| ≤ 5 * (x : ℝ) ^ ((31 : ℝ) / 32) := by
  sorry

theorem mathoverflow_233199 :
    Filter.Tendsto
      (fun x : ℕ => expectedPiRmc x / ((x : ℝ) / Real.log (x : ℝ)))
      Filter.atTop (nhds 1) := by
  sorry

theorem piRmc_uniform_trajectory_asymptotic :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in Filter.atTop,
      ∀ a ∈ constrainedResidues x,
        |piRmc x a / ((x : ℝ) / Real.log (x : ℝ)) - 1| < ε := by
  sorry

theorem unconstrained_asymptotic_and_strict_separation :
    (∀ x : ℕ, expectedPiRm x =
      (∑ n ∈ Finset.Icc 1 x,
        ∏ p ∈ (Finset.Icc 1 (Nat.sqrt n)).filter Nat.Prime, (1 - 1 / (p : ℝ))) - 1) ∧
    Filter.Tendsto
      (fun x : ℕ => expectedPiRm x / ((x : ℝ) / Real.log (x : ℝ)))
      Filter.atTop (nhds (2 * Real.exp (-Real.eulerMascheroniConstant))) ∧
    1 < 2 * Real.exp (-Real.eulerMascheroniConstant) ∧
    Filter.Tendsto (fun x : ℕ => expectedPiRmc x / expectedPiRm x)
      Filter.atTop (nhds (Real.exp Real.eulerMascheroniConstant / 2)) := by
  sorry

end Mathoverflow233199

end
