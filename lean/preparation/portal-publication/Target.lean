import Mathlib.Data.Nat.PrimeFin
import Mathlib.NumberTheory.Divisors

def karttunenBlock (n : ℕ) : Prop :=
  0 < n ∧ 2 ≤ n.primeFactors.card ∧
    ∀ p ∈ n.primeFactors, ∀ q ∈ n.primeFactors, ∀ r : ℕ,
      r.Prime → p < r → r < q → r ∈ n.primeFactors

def karttunenSquare (n : ℕ) : Prop :=
  karttunenBlock n ∧ ∃ m : ℕ, n = m ^ 2

noncomputable def karttunenRank (P : ℕ → Prop) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range (n + 1)).filter P).card

def karttunenAdjacent (p q : ℕ) : Prop :=
  p.Prime ∧ q.Prime ∧ p < q ∧ ∀ r : ℕ, p < r → r < q → ¬r.Prime

def wishpool_target_prop : Prop :=
  (∀ m : ℕ, karttunenBlock m ↔ karttunenSquare (m ^ 2)) ∧
  (∀ m : ℕ, karttunenBlock m →
    karttunenRank karttunenBlock m = karttunenRank karttunenSquare (m ^ 2)) ∧
  (∀ n : ℕ, karttunenSquare n ↔
    (∃ m : ℕ, n = m ^ 2) ∧ karttunenBlock n) ∧
  (∀ p q : ℕ, karttunenAdjacent p q → karttunenSquare ((p * q) ^ 2)) ∧
  (∀ n : ℕ, 0 < n → (∃ m : ℕ, n = m ^ 2) →
    ∀ p q : ℕ, karttunenAdjacent p q → n.primeFactors = {p,q} → karttunenSquare n)
