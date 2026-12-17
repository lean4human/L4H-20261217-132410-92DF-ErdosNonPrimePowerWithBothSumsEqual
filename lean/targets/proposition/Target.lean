import Mathlib

/-- For each distinct prime divisor of `n`, sum its largest power at most `n`. -/
def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- The largest sum of pairwise coprime terms in `[2, n]` whose prime divisors divide `n`. -/
noncomputable def erdos878CoprimeSum (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 2 n).powerset.filter fun S =>
    (S : Set ℕ).Pairwise Nat.Coprime ∧
      ∀ a ∈ S, ∀ p : ℕ, p.Prime → p ∣ a → p ∣ n).sup (fun S => S.sum id)

/-- The first question following the proof of Erdős's Theorem 2, printed page 115. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 0 < n ∧ 2 ≤ n.primeFactors.card ∧
    erdos878CoprimeSum n = erdos878PrimePowerSum n ∧
    erdos878PrimePowerSum n = n
