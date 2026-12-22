import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Finite

def HasTriplePacking {V : Type} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ p : Fin k × Fin 3 ↪ V, ∀ i : Fin k,
    G.Adj (p (i, 0)) (p (i, 1)) ∧ G.Adj (p (i, 1)) (p (i, 2))

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ (n k : ℕ) (G : SimpleGraph (Fin n)) (_ : DecidableRel G.Adj),
    N < n ∧ 2 < n ∧
    (∀ S : Finset (Fin n), S.card < 2 → (G.induce ((S : Set (Fin n))ᶜ)).Connected) ∧
    G.IsRegularOfDegree 3 ∧ 3 * k ≤ n ∧ ¬ HasTriplePacking G k
