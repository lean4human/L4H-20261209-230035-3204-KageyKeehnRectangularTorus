import Mathlib

universe u

/-- Kagey–Keehn, Conjecture 5.1.1, in coordinates on the decorated plane. -/
def wishpool_target_prop : Prop :=
  ∀ (T : Type u) (R : Subgroup (DihedralGroup 4)) [MulAction Rᵐᵒᵖ T]
    (n m : ℕ), 0 < n → 0 < m →
    ∀ (tiles : ZMod n → ZMod m → T) (F : ℤ × ℤ → T),
      (∀ x y : ℤ, F (x, y) = tiles (x : ZMod n) (y : ZMod m)) →
      ∀ (h : R) (A : ℤ × ℤ → ℤ × ℤ) (shift center : ℤ × ℤ),
        (((h : DihedralGroup 4) = DihedralGroup.r 1 ∧ A = (fun z => (-z.2, z.1))) ∨
         ((h : DihedralGroup 4) = DihedralGroup.r 3 ∧ A = (fun z => (z.2, -z.1))) ∨
         ((h : DihedralGroup 4) = DihedralGroup.r 1 * DihedralGroup.sr 0 ∧
           A = (fun z => (z.2, z.1))) ∨
         ((h : DihedralGroup 4) = DihedralGroup.r 3 * DihedralGroup.sr 0 ∧
           A = (fun z => (-z.2, -z.1)))) →
        (∀ z, F (A (z + shift) + center) = MulOpposite.op h • F z) →
        ∃ H : ZMod (Nat.gcd n m) → ZMod (Nat.gcd n m) → T,
          0 < Nat.gcd n m ∧
            ∀ z : ℤ × ℤ, F z = H (z.1 : ZMod (Nat.gcd n m)) (z.2 : ZMod (Nat.gcd n m))
