import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Perm
import Mathlib.SetTheory.Cardinal.Finite

open scoped Classical

/-- The ranks of 14325, with indices and ranks starting at zero. -/
def bks14325Pattern : Fin 5 → Fin 5 := ![0, 3, 2, 1, 4]

/-- Zero-based position of offset `a` in prescribed window `t`. -/
def bks14325Window (j : ℕ) (t : Fin j) (a : Fin 5) :
    Fin (5 + (j - 1) * 3) :=
  ⟨t.val * 3 + a.val, by omega⟩

/-- Count permutations satisfying all prescribed windows, allowing additional occurrences. -/
noncomputable def bks14325PackingCount (j : ℕ) : ℕ :=
  Nat.card {σ : Equiv.Perm (Fin (5 + (j - 1) * 3)) //
    ∀ (t : Fin j) (a b : Fin 5),
      σ (bks14325Window j t a) < σ (bks14325Window j t b) ↔
        bks14325Pattern a < bks14325Pattern b}

/-- Blitvić–Kammoun–Steingrímsson, §7 item 11, first assertion. -/
def wishpool_target_prop : Prop :=
  ∀ j : ℕ, 1 ≤ j →
    bks14325PackingCount j % 10 =
      if (∃ k : ℕ, 1 ≤ k ∧ j + 1 = 2 ^ k) then 1 else 6
