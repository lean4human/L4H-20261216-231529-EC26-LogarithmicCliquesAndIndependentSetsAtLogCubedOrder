import Mathlib

def wishpool_target_prop : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    let m : ℕ := ⌊(Real.log (n : ℝ)) ^ 3⌋₊
    let k : ℕ := ⌈Real.log (n : ℝ)⌉₊
    ∃ G : SimpleGraph (Fin n), ∀ S : Finset (Fin n), S.card = m →
      (∃ C : Finset (Fin n), C ⊆ S ∧ k ≤ C.card ∧ G.IsClique (C : Set (Fin n))) ∧
      (∃ I : Finset (Fin n), I ⊆ S ∧ k ≤ I.card ∧ G.IsIndepSet (I : Set (Fin n)))
