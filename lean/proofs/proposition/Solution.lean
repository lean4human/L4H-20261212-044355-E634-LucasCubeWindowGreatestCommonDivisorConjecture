import Target

private def LucasCubeWindow.lucas (n : ℕ) : ℤ :=
  (Nat.rec (motive := fun _ => ℤ × ℤ)
    (2, 1) (fun _ pair => (pair.2, pair.2 + pair.1)) n).1

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h₂ := h 2 (by decide) (by decide)
  change (if 6 ∣ (2 : ℕ) then _ else _) at h₂
  rw [ite_eq_right (by decide : ¬ 6 ∣ (2 : ℕ))] at h₂
  change 2 * Nat.setGcd (Set.range fun shift : ℕ =>
    (∑ i ∈ Finset.Icc 1 2, LucasCubeWindow.lucas (shift + i) ^ 3).natAbs) =
    Int.gcd (LucasCubeWindow.lucas 3 ^ 3 - 1) (LucasCubeWindow.lucas 4 ^ 3 - 9) at h₂
  have hg : Int.gcd (LucasCubeWindow.lucas 3 ^ 3 - 1)
      (LucasCubeWindow.lucas 4 ^ 3 - 9) = 1 := by
    decide +kernel
  rw [hg] at h₂
  omega
