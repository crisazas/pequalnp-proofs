import Mathlib
import PEqualNP.Defs

namespace PEqualNP.Outside.L_lib_7009

def cover : Finset (Fin 6 → Fin 3) :=
  {![1, 0, 0, 1, 1, 1], ![1, 1, 0, 0, 1, 0], ![2, 0, 0, 0, 0, 0], ![1, 1, 0, 1, 0, 2],
   ![0, 1, 1, 0, 1, 0], ![1, 0, 1, 1, 1, 0], ![0, 0, 0, 0, 2, 1], ![2, 1, 0, 0, 1, 1],
   ![0, 1, 0, 2, 0, 0], ![1, 0, 1, 0, 2, 2], ![0, 1, 0, 1, 1, 2], ![0, 2, 1, 1, 1, 2],
   ![2, 1, 1, 0, 0, 2], ![2, 2, 1, 1, 0, 1]}

theorem coverCard : cover.card ≤ 14 := by
  decide

theorem coverTable : ∀ x : Fin 6 → Bool,
    (Nat.testBit ((1952976103 : Nat) + (1445853409 : Nat) * 4294967296)
        (∑ i : Fin 6, if x i then 2 ^ (i : Nat) else 0) = true ↔
      ∃ cube ∈ cover, ∀ i : Fin 6, cube i = (2 : Fin 3) ∨ cube i = (if x i then 1 else 0)) := by
  decide

end PEqualNP.Outside.L_lib_7009

theorem PEqualNP.Outside.L_lib_7009 : (let code : (Fin 6 → Bool) → Nat := fun x => ∑ i : Fin 6, if x i then 2 ^ (i : Nat) else 0; ∃ cover : Finset (Fin 6 → Fin 3), cover.card ≤ 14 ∧ ∀ x : Fin 6 → Bool, (Nat.testBit ((1952976103 : Nat) + (1445853409 : Nat) * 4294967296) (code x) = true ↔ ∃ cube ∈ cover, ∀ i : Fin 6, cube i = (2 : Fin 3) ∨ cube i = (if x i then 1 else 0))) := by
  exact ⟨PEqualNP.Outside.L_lib_7009.cover, PEqualNP.Outside.L_lib_7009.coverCard, PEqualNP.Outside.L_lib_7009.coverTable⟩
