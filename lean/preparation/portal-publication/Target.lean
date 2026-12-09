import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

/-- The matrix action of a finite Kraus family. -/
noncomputable def YangCoherenceBreaking.krausApply {d r : ℕ}
    (K : Fin r → Matrix (Fin d) (Fin d) ℂ)
    (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  ∑ s : Fin r, K s * X * (K s)ᴴ

/-- Each column of each Kraus operator is supported on at most one basis vector. -/
def YangCoherenceBreaking.IsIncoherentKraus {d r : ℕ}
    (K : Fin r → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ s j, ∃ k, ∀ i, i ≠ k → K s i j = 0

/-- Every positive semidefinite input of trace one has diagonal output. -/
def YangCoherenceBreaking.IsCoherenceBreaking {d : ℕ}
    (Φ : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ ρ, ρ.PosSemidef → ρ.trace = 1 → ∀ i j, i ≠ j → Φ ρ i j = 0

/-- Insert conjugation by the same unitary between successive uses of the channel. -/
noncomputable def YangCoherenceBreaking.amended {d r : ℕ}
    (K : Fin r → Matrix (Fin d) (Fin d) ℂ)
    (U : Matrix (Fin d) (Fin d) ℂ) (n : ℕ) :=
  YangCoherenceBreaking.krausApply K ∘
    (LinearMap.mulLeftRight ℂ (U, Uᴴ) ∘ YangCoherenceBreaking.krausApply K)^[n - 1]

/-- The amendment conjecture for every incoherent channel with finite index at least two. -/
def wishpool_target_prop : Prop :=
  ∀ (d r : ℕ) (K : Fin r → Matrix (Fin d) (Fin d) ℂ),
    (∑ s : Fin r, (K s)ᴴ * K s) = 1 →
    YangCoherenceBreaking.IsIncoherentKraus K →
    ∀ n : ℕ, 2 ≤ n →
      YangCoherenceBreaking.IsCoherenceBreaking (YangCoherenceBreaking.krausApply K)^[n] →
      (∀ k, 1 ≤ k → k < n →
        ¬ YangCoherenceBreaking.IsCoherenceBreaking (YangCoherenceBreaking.krausApply K)^[k]) →
      ∃ U ∈ Matrix.unitaryGroup (Fin d) ℂ,
        ¬ YangCoherenceBreaking.IsCoherenceBreaking (YangCoherenceBreaking.amended K U n)
