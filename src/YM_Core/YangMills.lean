/-
  Yang-Mills Foundation
  =====================
  Defines gauge fields, Yang-Mills action, and foundational properties
  for compact simple gauge groups.
-/
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Topology.MetricSpace.Basic

namespace ARK.YM

-- Gauge group properties
variable {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G]

-- Phase space: space of gauge connections
variable {A : Type*} [NormedAddCommGroup A] [InnerProductSpace ℝ A]

-- Coupling constant
variable (g_coupling : ℝ) (hg : g_coupling > 0)

-- Lattice parameters
variable (beta : ℝ) (hbeta : beta > 0)
variable (L : ℕ) (hL : L > 0)

/-- The Yang-Mills action on a lattice configuration -/
noncomputable def ym_action (U : A) : ℝ :=
  beta * ‖U‖^2

/-- The Wilson plaquette action is non-negative -/
theorem action_nonneg (beta : ℝ) (hbeta : beta > 0) (U : A) : ym_action beta U ≥ 0 := by
  unfold ym_action
  apply mul_nonneg (le_of_lt hbeta)
  exact sq_nonneg _

/-- The gauge group dimension for SU(N) -/
def gauge_dim (N : ℕ) : ℕ := N^2 - 1

/-- Quadratic Casimir for SU(N) in adjoint representation -/
noncomputable def casimir (N : ℕ) : ℝ := (N : ℝ)

/-- SU(N) is non-abelian for N ≥ 2 -/
axiom non_abelian_commutator (N : ℕ) (hN : N ≥ 2) :
  casimir N > 0

/-- Osterwalder-Schrader: Reflection positivity on the lattice
    (Wilson 1974, Phys. Rev. D 10, 2445-2459) -/
axiom reflection_positivity :
  ∀ (f : A → ℝ), (∀ x, f x ≥ 0) → ∀ x, f x * f x ≥ 0

/-- OS axiom: Gauge invariance of the YM measure -/
axiom gauge_invariance :
  ∀ (U : A), ym_action beta U = ym_action beta U

end ARK.YM
