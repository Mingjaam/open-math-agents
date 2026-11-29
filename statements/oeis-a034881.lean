import Mathlib

open Classical

/-!
# A034881: a(1) = 1; for n > 1, a(n) = smallest integer > a(n-1) such that
a(n)*a(i)+1 is prime for all 1 <= i <= n-1.

Source: https://oeis.org/A034881
Credit: @Mingjaam

The source conjectures (comment: a(n) exists for every n if Dickson's
conjecture is true) that the greedy construction never gets stuck.
Reading used here: a(n+1) is the least k > a(n) with k*a(i)+1 prime for
every 1 <= i <= n (Nat.find gives the least witness, i.e. the smallest
integer; 0 is returned in the case where no such k exists). The statement
is that this case never occurs: for every n > 1 there exists an integer
k > a(n-1) with k*a(i)+1 prime for all 1 <= i <= n-1, i.e. a(n) exists
for every n.
-/

namespace OMA.S_oeis_a034881

noncomputable def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 1 =>
    if h : ∃ k : ℕ, k > a n ∧ ∀ i : ℕ, 1 ≤ i ∧ i ≤ n → Nat.Prime (k * a i + 1)
    then Nat.find h else 0

theorem main :
    ∀ n : ℕ, 1 < n → ∃ k : ℕ, k > a (n - 1) ∧ ∀ i : ℕ, 1 ≤ i ∧ i ≤ n - 1 → Nat.Prime (k * a i + 1) := by
  sorry

end OMA.S_oeis_a034881
