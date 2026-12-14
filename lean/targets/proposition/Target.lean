import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    let inner (u v : Fin d → Quaternion ℝ) : Quaternion ℝ :=
      Finset.univ.sum (fun r : Fin d => star (u r) * v r)
    ∃ bases : Fin (2 * d + 1) → Fin d → Fin d → Quaternion ℝ,
      Function.Injective bases ∧
      (∀ (b : Fin (2 * d + 1)) (i j : Fin d),
        inner (bases b i) (bases b j) = (if i = j then 1 else 0)) ∧
      (∀ (b c : Fin (2 * d + 1)), b ≠ c → ∀ i j : Fin d,
        let q := inner (bases b i) (bases c j)
        q.re ^ 2 + q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 = (1 : ℝ) / (d : ℝ))
