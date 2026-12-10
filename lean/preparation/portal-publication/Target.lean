import Mathlib.Data.Fintype.BigOperators

/- Adapted from TrureTuring, D5/S3/Combinatorics/LatinEulerianDefs.lean,
   at 1161e97e2525bf5f234321685d4420c8c52f30a4. -/

/-- Each row and each column is a permutation of the symbols. -/
def LatinEulerianInterior.IsLatin (n : ℕ) (L : Fin n → Fin n → Fin n) : Prop :=
  (∀ i, Function.Bijective (L i)) ∧ (∀ c, Function.Bijective (fun i => L i c))

/-- Count strict ascents between consecutive rows in column `c`. -/
def LatinEulerianInterior.colAscents (n : ℕ) (L : Fin n → Fin n → Fin n)
    (c : Fin n) : ℕ :=
  ((Finset.range n).filter fun j =>
    ∃ h : j + 1 < n, L ⟨j, Nat.lt_trans (Nat.lt_succ_self j) h⟩ c < L ⟨j + 1, h⟩ c).card

/-- Sum the ascent counts over all columns. -/
def LatinEulerianInterior.totalAscents (n : ℕ) (L : Fin n → Fin n → Fin n) : ℕ :=
  ∑ c, LatinEulerianInterior.colAscents n L c

/-- Mirzavaziri–Yaqubi, arXiv:2609.25100v1, Remark 4.16(i). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ k : ℕ, 2 ≤ k → k ≤ n - 3 →
    ∃ L : Fin n → Fin n → Fin n,
      LatinEulerianInterior.IsLatin n L ∧ LatinEulerianInterior.totalAscents n L = k * n
