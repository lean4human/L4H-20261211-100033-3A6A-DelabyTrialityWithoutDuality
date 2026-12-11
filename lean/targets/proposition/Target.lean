import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 10 ≤ n → ∀ useAlternating : Bool,
    ∃ (X : Type) (typeOf : X → Fin 3) (incident : X → X → Prop)
      (aut : Subgroup (Equiv.Perm X)),
      let isFlag : Set X → Prop := fun F =>
        ∀ x y : X, x ∈ F → y ∈ F → x ≠ y → incident x y
      let hasType : Set X → Fin 3 → Prop := fun F i =>
        ∃ x : X, x ∈ F ∧ typeOf x = i
      let isChamber : Set X → Prop := fun C =>
        isFlag C ∧ ∀ i : Fin 3, hasType C i
      let inResidue : Set X → X → Prop := fun F x =>
        x ∉ F ∧ ∀ y : X, y ∈ F → incident x y
      let preservesIncidence : Equiv.Perm X → Prop := fun e =>
        ∀ x y : X, incident (e x) (e y) ↔ incident x y
      let hasCorrelation : Equiv.Perm (Fin 3) → Prop := fun p =>
        ∃ e : Equiv.Perm X, preservesIncidence e ∧
          ∀ x : X, typeOf (e x) = p (typeOf x)
      Nonempty X ∧
        (∀ x : X, incident x x) ∧
        (∀ x y : X, incident x y → incident y x) ∧
        (∀ x y : X, incident x y → x ≠ y → typeOf x ≠ typeOf y) ∧
        (∀ F : Set X, isFlag F → ∃ C : Set X, isChamber C ∧ F ⊆ C) ∧
        (∀ e : Equiv.Perm X,
          e ∈ aut ↔ preservesIncidence e ∧ ∀ x : X, typeOf (e x) = typeOf x) ∧
        (∀ C D : Set X, isChamber C → isChamber D →
          ∃ e : Equiv.Perm X, e ∈ aut ∧ (fun x : X => e x) '' C = D) ∧
        (∀ F : Set X, isFlag F →
          (∃ i j : Fin 3, i ≠ j ∧ ¬ hasType F i ∧ ¬ hasType F j) →
          ∀ x y : X, inResidue F x → inResidue F y →
            Relation.ReflTransGen
              (fun u v : X => inResidue F u ∧ inResidue F v ∧ u ≠ v ∧ incident u v)
              x y) ∧
        (∀ F : Set X, isFlag F →
          (∃ i : Fin 3, ∀ j : Fin 3, hasType F j ↔ j ≠ i) →
          ∃ C D : Set X,
            isChamber C ∧ isChamber D ∧ F ⊆ C ∧ F ⊆ D ∧ C ≠ D ∧
              ∀ E : Set X, isChamber E → F ⊆ E → E = C ∨ E = D) ∧
        (∃ p : Equiv.Perm (Fin 3), (∀ i : Fin 3, p i ≠ i) ∧ hasCorrelation p) ∧
        (∀ i j : Fin 3, i ≠ j → ¬ hasCorrelation (Equiv.swap i j)) ∧
        (if useAlternating = true then
          Nonempty (aut ≃* alternatingGroup (Fin n))
        else
          Nonempty (aut ≃* Equiv.Perm (Fin n)))
