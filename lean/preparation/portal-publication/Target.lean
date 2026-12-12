import Mathlib

def wishpool_target_prop : Prop :=
  let lucas (n : ℕ) : ℤ :=
    (Nat.rec (motive := fun _ => ℤ × ℤ)
      (2, 1) (fun _ pair => (pair.2, pair.2 + pair.1)) n).1
  ∀ k : ℕ, 0 < k → 2 ∣ k →
    let window (shift : ℕ) : ℤ :=
      Finset.sum (Finset.Icc 1 k) (fun i => lucas (shift + i) ^ 3)
    let windowGcd := Nat.setGcd (Set.range fun shift : ℕ => (window shift).natAbs)
    let endpointGcd := Int.gcd (lucas (k + 1) ^ 3 - 1) (lucas (k + 2) ^ 3 - 9)
    if 6 ∣ k then windowGcd = endpointGcd else 2 * windowGcd = endpointGcd
