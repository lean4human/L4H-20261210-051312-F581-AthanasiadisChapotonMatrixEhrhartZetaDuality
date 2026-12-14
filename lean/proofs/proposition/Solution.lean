-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Poset.EhrhartZeta.MatrixDuality

/-- Move each lattice-point bound between the point and the chain subtype. -/
private def acMultichainsEquivChains (E : Type*) [Fintype E] [Preorder E] (k l : ℕ) :
    ACPreorderMultichains E k l ≃ MatrixEhrhartZeta.Chains (E := E) k l := by
  unfold MatrixEhrhartZeta.Chains
  refine
    { toFun := fun c => ⟨fun i => (c.val i).val, ?_, ?_⟩
      invFun := fun p => ⟨fun i => ⟨p.val i, ?_⟩, ?_⟩
      left_inv := ?_
      right_inv := ?_ }
  · intro i j hij
    exact c.property hij
  · intro i I hI
    exact (c.val i).property I (fun a b hab hb => hI hab hb)
  · intro I hI
    exact p.property.2 i I (by
      intro a b hab hb
      exact hI a b hab hb)
  · intro i j hij
    exact p.property.1 hij
  · intro c
    apply Subtype.ext
    funext i
    apply Subtype.ext
    rfl
  · intro p
    apply Subtype.ext
    funext i
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro E instFintype instPreorder instNonempty k l
  calc
    Nat.card (ACPreorderMultichains E k l) =
        Nat.card (MatrixEhrhartZeta.Chains (E := E) k l) :=
      Nat.card_congr (acMultichainsEquivChains E k l)
    _ = Nat.card (MatrixEhrhartZeta.Chains (E := Eᵒᵈ) l k) :=
      MatrixEhrhartZeta.matrix_duality (E := E) k l
    _ = Nat.card (ACPreorderMultichains Eᵒᵈ l k) :=
      Nat.card_congr (acMultichainsEquivChains Eᵒᵈ l k).symm
