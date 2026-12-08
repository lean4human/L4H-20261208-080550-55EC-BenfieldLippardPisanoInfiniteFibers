import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Interval.Finset.Nat

/-- The integer `(a, b)`-Fibonacci sequence with initial values `0` and `1`. -/
def BenfieldLippard.fib (a b : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => a * fib a b (n + 1) + b * fib a b n

/-- The shift `p` preserves the residues at all indices from `s` onward. -/
def BenfieldLippard.TailPeriod (a b : ℤ) (m s p : ℕ) : Prop :=
  ∀ n : ℕ, s ≤ n → (fib a b (n + p) : ZMod m) = (fib a b n : ZMod m)

/-- The smallest positive shift admitting a periodic tail. -/
def BenfieldLippard.LeastPeriod (a b : ℤ) (m p : ℕ) : Prop :=
  0 < p ∧ (∃ s : ℕ, TailPeriod a b m s p) ∧
    ∀ q : ℕ, 0 < q → (∃ t : ℕ, TailPeriod a b m t q) → p ≤ q

/-- Count zero residues in a block of length `p` starting at `s`. -/
def BenfieldLippard.zeroCount (a b : ℤ) (m s p : ℕ) : ℕ :=
  ((Finset.Ico s (s + p)).filter fun n => (fib a b n : ZMod m) = 0).card

/-- The exclusions in (i)–(v). The three pairs split between (i) and (ii) are
excluded for every modulus greater than one. -/
def BenfieldLippard.Excluded (a b : ℤ) : Prop :=
  (a, b) ∈ ({(0, 1), (1, 0), (-1, -1), (-2, -1), (2, -1)} : Finset (ℤ × ℤ)) ∨
    (a, b) ∈ ({(-1, 0), (1, -1), (0, -1)} : Finset (ℤ × ℤ)) ∨
    (b = 1 ∧ a ≠ 0) ∨
    (b = -1 ∧ a ∉ ({-2, -1, 0, 1, 2} : Finset ℤ)) ∨
    (b ≠ 1 ∧ b ≠ -1 ∧ |a| - |b| = 1)

/-- Benfield–Lippard Conjecture 5.4, arXiv:2407.20048v2, p. 15. -/
def wishpool_target_prop : Prop :=
  ∀ a b : ℤ, ¬ BenfieldLippard.Excluded a b → ∀ n : ℕ,
    Set.Infinite {m : ℕ | 1 < m ∧
      ∃ s p : ℕ, BenfieldLippard.LeastPeriod a b m p ∧
        BenfieldLippard.TailPeriod a b m s p ∧ BenfieldLippard.zeroCount a b m s p = n}
