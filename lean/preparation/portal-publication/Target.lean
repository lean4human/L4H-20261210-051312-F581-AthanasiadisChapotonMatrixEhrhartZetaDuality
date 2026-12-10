import Mathlib

open scoped BigOperators

abbrev ACPreorderLatticePoints (E : Type*) [Preorder E] (l : ℕ) :=
  {x : E → ℕ // ∀ I : Finset E,
    (∀ a b : E, a ≤ b → b ∈ I → a ∈ I) →
      (∑ e ∈ I, x e) ≤ l * I.card}

abbrev ACPreorderMultichains (E : Type*) [Preorder E] (k l : ℕ) :=
  {c : Fin k → ACPreorderLatticePoints E l // Monotone c}

def wishpool_target_prop : Prop :=
  ∀ (E : Type*) [Fintype E] [Preorder E] [Nonempty E] (k l : ℕ),
    Nat.card (ACPreorderMultichains E k l) =
      Nat.card (ACPreorderMultichains Eᵒᵈ l k)
