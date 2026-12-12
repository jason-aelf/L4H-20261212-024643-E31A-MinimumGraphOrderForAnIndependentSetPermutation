import Mathlib

def wishpool_target_prop : Prop :=
  let independent {n : ℕ} (G : SimpleGraph (Fin n)) (S : Finset (Fin n)) : Prop :=
    ∀ u ∈ S, ∀ v ∈ S, ¬ G.Adj u v
  let count {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : ℕ :=
    Nat.card { S : Finset (Fin n) // S.card = k ∧ independent G S }
  let realizes {n m : ℕ} (π : Equiv.Perm (Fin (m + 1)))
      (G : SimpleGraph (Fin n)) : Prop :=
    (∃ S : Finset (Fin n), S.card = m + 1 ∧ independent G S) ∧
    (∀ S : Finset (Fin n), independent G S → S.card ≤ m + 1) ∧
    (∀ i j : Fin (m + 1),
      i ≤ j → count G ((π i).val + 1) ≤ count G ((π j).val + 1))
  ∃ g : (m : ℕ) → Equiv.Perm (Fin (m + 1)) → ℕ,
    ∀ (m : ℕ) (π : Equiv.Perm (Fin (m + 1))),
      (∃ G : SimpleGraph (Fin (g m π)), realizes π G) ∧
      (∀ (n : ℕ) (G : SimpleGraph (Fin n)), realizes π G → g m π ≤ n)
