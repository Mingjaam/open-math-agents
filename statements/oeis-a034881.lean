import Mathlib

/-!
# A034881: a(1) = 1; for n > 1, a(n) = smallest integer > a(n-1) such that
a(n)*a(i)+1 is prime for all 1 <= i <= n-1.

Source: https://oeis.org/A034881
Credit: @Mingjaam

The source conjectures (comment: "a(n) exists for every n if Dickson's
conjecture is true") that the greedy construction never gets stuck. Reading
used here: nextA a is the least integer k with k larger than every element
of a (equivalently k > a(n-1), since the sequence is strictly increasing
while it exists) and k*v+1 prime for every v in a; nextA returns 0 if no
such k exists. greedyPrefix m is the list (a(1), ..., a(m)) of the first m
greedy terms. The statement is that nextA never returns 0, i.e. that a(n)
exists for every n.
-/

namespace OMA.S_oeis_a034881

noncomputable def nextA (a : List ℕ) : ℕ :=
  if h : ∃ k, (∀ v ∈ a, k > v) ∧ (∀ v ∈ a, Nat.Prime (k * v + 1)) then Nat.find h else 0

noncomputable def greedyPrefix (m : ℕ) : List ℕ :=
  Nat.iterate (fun a => a ++ [nextA a]) m [1]

theorem main :
    ∀ m : ℕ, ∃ k : ℕ, (∀ v ∈ greedyPrefix m, k > v) ∧ (∀ v ∈ greedyPrefix m, Nat.Prime (k * v + 1)) := by
  sorry

end OMA.S_oeis_a034881
