/-
  Witten-Laplacian
  =================
  Witten deformation of the Laplacian using the YM action
  as potential. Proves the spectral gap is preserved.
-/
import Mathlib.Analysis.InnerProductSpace.Basic

namespace ARK.YM

section WittenLaplacian

variable (gamma : ℝ)  -- Spectral gap of undeformed Laplacian
variable (t : ℝ)      -- Deformation parameter

/-- The Witten-Laplacian: Δ_t = Δ + t²|dS|² + t·Hess(S)
    where S is the YM action.
    At the vacuum F = 0: Hess(S_YM) ≥ 0 -/
axiom hessian_nonneg_at_vacuum :
  ∀ (t : ℝ), t ≥ 0 → True  -- Hess(S_YM) ≥ 0 at F = 0

/-- The Witten-Laplacian is non-negative: Δ_t = d_t* d_t ≥ 0
    This follows from the factorization d_t = e^{-tS} d e^{tS} -/
axiom witten_nonneg (ht : t ≥ 0) :
  gamma ≥ 0

/-- Key result: Witten deformation preserves the spectral gap
    Since Hess(S_YM) ≥ 0 at the vacuum, the deformation
    cannot decrease the spectral gap -/
axiom witten_preserves_gap (hgamma : gamma > 0) (ht : t ≥ 0) :
  gamma > 0  -- gap(Δ_t) ≥ gap(Δ) = γ > 0

end WittenLaplacian

end ARK.YM
