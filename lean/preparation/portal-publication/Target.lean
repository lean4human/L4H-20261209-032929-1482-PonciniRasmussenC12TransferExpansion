import Mathlib.Data.Finset.Piecewise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.Matrix.Polynomial

open Matrix

variable {F : Type*} [Field F]

/-- The vertex weights of (C.15). -/
def PonciniRasmussenC12.Rcoef (u : F) (j k l m : Fin 2) : F :=
  if j = m ∧ l = k then 1
  else if j = l ∧ k = m ∧ j ≠ k then u
  else if j = k ∧ l = m ∧ j ≠ l then u
  else 0

def PonciniRasmussenC12.Kcoef (j k : Fin 2) : F := if j = k then 1 else 0

/-- Embed the two-site operator into the tensor-word basis, in site order a, b. -/
def PonciniRasmussenC12.twoSite (N : ℕ) (u : F) (a b : Fin N) : Matrix (Fin N → Fin 2) (Fin N → Fin 2) F :=
  fun x y => if (∀ c, c ≠ a → c ≠ b → x c = y c) then PonciniRasmussenC12.Rcoef u (y a) (x a) (y b) (x b) else 0

def PonciniRasmussenC12.oneSite (N : ℕ) (a : Fin N) : Matrix (Fin N → Fin 2) (Fin N → Fin 2) F :=
  fun x y => if (∀ c, c ≠ a → x c = y c) then PonciniRasmussenC12.Kcoef (y a) (x a) else 0

/-- The decreasing row, first boundary, increasing row, and auxiliary boundary of (C.12). -/
def PonciniRasmussenC12.preTrace (n : ℕ) (u : F) : Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) F :=
  ((List.ofFn fun i : Fin n => PonciniRasmussenC12.twoSite (n + 1) u (Fin.castSucc (Fin.rev i)) (Fin.last n)).prod *
      PonciniRasmussenC12.oneSite (n + 1) 0) *
    ((List.ofFn fun i : Fin n => PonciniRasmussenC12.twoSite (n + 1) u (Fin.last n) (Fin.castSucc i)).prod *
      PonciniRasmussenC12.oneSite (n + 1) (Fin.last n))

def PonciniRasmussenC12.transfer (n : ℕ) (u : F) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) F :=
  fun x y => ∑ s : Fin 2, PonciniRasmussenC12.preTrace n u (Fin.snoc x s) (Fin.snoc y s)

/-- The sum of adjacent pairs of bit flips in (C.40). -/
def PonciniRasmussenC12.hamiltonian (n : ℕ) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) F :=
  ∑ i : Fin n, if h : i.1 + 1 < n then
    (fun x y => if (∀ c, c ≠ i → c ≠ ⟨i.1 + 1, h⟩ → x c = y c) ∧ x i ≠ y i ∧
      x ⟨i.1 + 1, h⟩ ≠ y ⟨i.1 + 1, h⟩ then 1 else 0)
  else 0

noncomputable def PonciniRasmussenC12.mPoly (j : ℕ) : Polynomial F :=
  ∏ k ∈ Finset.range j, (Polynomial.X - Polynomial.C ((j : F) - 1 - 2 * k))

/-- The quotient (C.65). On the arguments in (C.66), the only negative argument of
a double factorial can be −1, and its `toNat` gives the value 0!! = 1. -/
noncomputable def PonciniRasmussenC12.dfBinom (n₁ n₂ : ℤ) : F :=
  (n₁.toNat.doubleFactorial : F) /
    ((n₂.toNat.doubleFactorial : F) * ((n₁ - n₂).toNat.doubleFactorial : F))

/-- Poncini–Rasmussen, arXiv:2206.14462v2, Conjecture C.12, equation (C.66). -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [IsAlgClosed F] [CharZero F] (n : ℕ), 1 ≤ n → ∀ u : F,
    PonciniRasmussenC12.transfer n u = (2 : F) •
      ∑ k ∈ Finset.range n, ((1 + u ^ 2) ^ (n - k) * (2 * u) ^ k) •
        ∑ j ∈ Finset.range (k / 2 + 1),
          (PonciniRasmussenC12.dfBinom ((n : ℤ) - k - 2 + 2 * j) (2 * j) * (-1) ^ j /
            ((k - 2 * j).factorial : F)) •
            Polynomial.aeval (PonciniRasmussenC12.hamiltonian n : Matrix (Fin n → Fin 2) (Fin n → Fin 2) F)
              (PonciniRasmussenC12.mPoly (F := F) (k - 2 * j))
