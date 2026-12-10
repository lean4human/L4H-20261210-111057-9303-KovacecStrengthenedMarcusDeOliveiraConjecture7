import Mathlib

open _root_.Matrix
open scoped BigOperators

noncomputable def KovacecMOC.sigmaPoint {n : ℕ} (a b : Fin n → ℂ) (sigma : Equiv.Perm (Fin n)) : ℂ :=
  ∏ i, (a i + b (sigma i))

noncomputable def KovacecMOC.detRange {n : ℕ} (a b : Fin n → ℂ) : Set ℂ :=
  {z | ∃ U ∈ unitaryGroup (Fin n) ℂ, z = (diagonal a + U * diagonal b * star U).det}

noncomputable def KovacecMOC.graph {n : ℕ} (a b : Fin n → ℂ) : Set ℂ :=
  ⋃ (sigma : Equiv.Perm (Fin n)) (i : Fin n) (j : Fin n) (_ : i ≠ j),
    segment ℝ (KovacecMOC.sigmaPoint a b sigma)
      (KovacecMOC.sigmaPoint a b (sigma * Equiv.swap i j))

def KovacecMOC.exterior (G : Set ℂ) : Set ℂ :=
  {p | ∀ M : ℝ, 0 < M → ∃ q : ℂ, dist p q = M ∧ Disjoint (segment ℝ p q) G}

def KovacecMOC.IsJordanCurve (J : Set ℂ) : Prop :=
  ∃ gamma : Circle → ℂ, Continuous gamma ∧ Function.Injective gamma ∧ Set.range gamma = J

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (a b : Fin n → ℂ),
    KovacecMOC.IsJordanCurve (frontier (KovacecMOC.exterior (KovacecMOC.graph a b))) →
      ∀ x ∉ frontier (KovacecMOC.exterior (KovacecMOC.graph a b)),
        Bornology.IsBounded
          (connectedComponentIn (frontier (KovacecMOC.exterior (KovacecMOC.graph a b)))ᶜ x) →
          KovacecMOC.detRange a b ⊆
            closure (connectedComponentIn
              (frontier (KovacecMOC.exterior (KovacecMOC.graph a b)))ᶜ x)
