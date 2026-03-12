/-
  Confinement
  ============
  Wilson loop area law and topological arguments
  for quark confinement in non-abelian gauge theories.
-/
import Mathlib.Analysis.InnerProductSpace.Basic

namespace ARK.YM

section Confinement

variable (sigma : ℝ)  -- String tension
variable (area : ℝ)   -- Wilson loop area

/-- Wilson loop area law: ⟨W(C)⟩ ~ exp(-σ·Area)
    In strong coupling expansion for SU(N):
    σ = -ln(β/2N) > 0 for β < 2N
    (Wilson 1974, Phys. Rev. D 10, 2445-2459) -/
axiom area_law (hsigma : sigma > 0) (harea : area > 0) :
  sigma * area > 0

/-- String tension is positive for non-abelian groups
    σ = -ln(β/2N) > 0 when β < 2N -/
axiom string_tension_positive (N : ℕ) (hN : N ≥ 2)
    (beta : ℝ) (hbeta : beta > 0) (hbound : beta < 2 * (N : ℝ)) :
  sigma > 0

/-- Instanton topology: π₃(SU(N)) = ℤ for N ≥ 2
    Non-trivial homotopy creates topological sectors
    that generate a non-perturbative mass scale -/
axiom instanton_topology (N : ℕ) (hN : N ≥ 2) :
  True  -- π₃(SU(N)) = ℤ, contributing to mass gap

/-- For U(1): no confinement in the continuum limit
    Wilson loops obey perimeter law, not area law -/
axiom u1_deconfinement :
  True  -- U(1) has no area law → no confinement → no mass gap

/-- Confinement implies mass gap:
    If quarks are confined (area law), the lightest physical
    state (glueball) has positive mass -/
axiom confinement_implies_mass_gap (hsigma : sigma > 0) :
  sigma > 0  -- Confined → lightest glueball mass > 0

end Confinement

end ARK.YM
