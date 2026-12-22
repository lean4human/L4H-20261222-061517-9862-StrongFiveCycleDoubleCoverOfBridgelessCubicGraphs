import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Card

def wishpool_target_prop : Prop :=
  ∀ (V E : Type) [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]
    (a b : E → V), (∀ e, a e ≠ b e) →
    let degree := fun (D : Finset E) (v : V) =>
      (D.filter fun e => a e = v ∨ b e = v).card
    let cycle := fun D : Finset E => ∀ v, degree D v = 0 ∨ degree D v = 2
    let circuit := fun C : Finset E =>
      C.Nonempty ∧ cycle C ∧
      ∀ U : Set V, (∀ e ∈ C, a e ∈ U ↔ b e ∈ U) →
        ∀ e ∈ C, ∀ d ∈ C, (a e ∈ U ↔ a d ∈ U)
    (∀ v, degree Finset.univ v = 3) →
    (∀ e : E, ∀ U : Set V, (∀ d : E, d ≠ e → (a d ∈ U ↔ b d ∈ U)) →
      (a e ∈ U ↔ b e ∈ U)) →
    ∀ C, circuit C →
      ∃ D : Fin 5 → Finset E, (∀ i, cycle (D i)) ∧
        (∀ e, (Finset.univ.filter fun i => e ∈ D i).card = 2) ∧
        ∃ i, C ⊆ D i
