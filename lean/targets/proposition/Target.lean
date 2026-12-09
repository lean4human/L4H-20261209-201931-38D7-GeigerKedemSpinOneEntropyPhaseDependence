import Mathlib

open MeasureTheory

noncomputable def GeigerKedemSpinOne.density
    (thetaAlpha thetaBeta phaseX phaseZ phi : ℝ) : ℝ :=
  Complex.normSq
    (((Real.sin thetaAlpha * Real.cos thetaBeta : ℝ) : ℂ) *
        Complex.exp
          (((phaseX + 2 * phi : ℝ) : ℂ) * Complex.I) +
      (Real.cos thetaAlpha : ℂ) *
        Complex.exp ((phi : ℂ) * Complex.I) +
      ((Real.sin thetaAlpha * Real.sin thetaBeta : ℝ) : ℂ) *
        Complex.exp
          (((phaseZ - 2 * phi : ℝ) : ℂ) * Complex.I)) /
    (2 * Real.pi)

noncomputable def GeigerKedemSpinOne.spinEntropy
    (thetaAlpha thetaBeta phaseX phaseZ : ℝ) : ℝ :=
  -(∫ phi in (0 : ℝ)..(2 * Real.pi),
      GeigerKedemSpinOne.density thetaAlpha thetaBeta phaseX phaseZ phi *
        Real.log
          (GeigerKedemSpinOne.density thetaAlpha thetaBeta phaseX phaseZ phi)) +
    Real.binEntropy (Real.cos thetaAlpha ^ 2) +
    Real.sin thetaAlpha ^ 2 *
      Real.binEntropy (Real.cos thetaBeta ^ 2)

/-- Conjecture 1 for spin 1, comparing equations (17) and (18). -/
def wishpool_target_prop : Prop :=
  ∀ thetaAlpha thetaBeta phaseX phaseZ : ℝ,
    thetaAlpha ∈ Set.Icc 0 (Real.pi / 2) →
    thetaBeta ∈ Set.Icc 0 (Real.pi / 2) →
    phaseX ∈ Set.Ico 0 (2 * Real.pi) →
    phaseZ ∈ Set.Ico 0 (2 * Real.pi) →
    GeigerKedemSpinOne.spinEntropy thetaAlpha thetaBeta phaseX phaseZ =
      GeigerKedemSpinOne.spinEntropy thetaAlpha thetaBeta 0 0
