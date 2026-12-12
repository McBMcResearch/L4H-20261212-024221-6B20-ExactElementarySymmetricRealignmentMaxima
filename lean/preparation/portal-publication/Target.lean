import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  let isDensity {ι : Type} [Fintype ι] (ρ : Matrix ι ι ℂ) : Prop :=
    ρ.PosSemidef ∧ ρ.trace = 1
  let State (m n : ℕ) := Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ
  let isSeparable {m n : ℕ} (ρ : State m n) : Prop :=
    ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → Matrix (Fin m) (Fin m) ℂ)
      (τ : Fin k → Matrix (Fin n) (Fin n) ℂ),
      (∀ i, 0 < p i) ∧
      (∑ i, p i) = 1 ∧
      (∀ i, isDensity (σ i) ∧ isDensity (τ i)) ∧
      ρ = ∑ i, (p i : ℂ) • ((fun (a, b) (c, d) => σ i a c * τ i b d) : State m n)
  let singularValues {m n : ℕ} (ρ : State m n) :
      Fin (Fintype.card (Fin m × Fin m)) → ℝ :=
    let R : Matrix (Fin m × Fin m) (Fin n × Fin n) ℂ :=
      fun (i, j) (a, b) => ρ (i, a) (j, b)
    let h := R.posSemidef_self_mul_conjTranspose.isHermitian
    fun i => Real.sqrt (h.eigenvalues₀ i)
  let objective {m n : ℕ} (ell : ℕ) (ρ : State m n) : ℝ :=
    (Finset.univ.val.map (singularValues ρ)).esymm ell
  ∃ (separableMaximum traceNormMaximum : ℕ → ℕ → ℕ → ℝ),
    ∀ (m n ell : ℕ), 2 ≤ m → m ≤ n → 2 ≤ ell → ell ≤ m ^ 2 →
      IsGreatest {x : ℝ | ∃ ρ : State m n,
        isDensity ρ ∧ isSeparable ρ ∧ objective ell ρ = x} (separableMaximum m n ell) ∧
      IsGreatest {x : ℝ | ∃ ρ : State m n,
        isDensity ρ ∧ (∑ i, singularValues ρ i) ≤ 1 ∧ objective ell ρ = x}
        (traceNormMaximum m n ell)
