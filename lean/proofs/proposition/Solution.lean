-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.CoherenceBreakingAmendment

open D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation
  (IsKrausChannel krausApply)
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf (MatrixMap)
open D5.S3.Quantum.QuantumChannels.CoherenceBreakingAmendment
  (IsIncoherentKraus IsCoherenceBreaking amended claim result)

private theorem yangCoherenceBreaking_krausApply_eq {d r : ℕ}
    (K : Fin r → Matrix (Fin d) (Fin d) ℂ) :
    YangCoherenceBreaking.krausApply K = krausApply K := by
  funext X
  simp only [YangCoherenceBreaking.krausApply, krausApply.eq_1, MatrixMap.of_kraus,
    LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, YangCoherenceBreaking.IsIncoherentKraus,
    YangCoherenceBreaking.IsCoherenceBreaking, YangCoherenceBreaking.amended,
    yangCoherenceBreaking_krausApply_eq, claim, IsKrausChannel, IsIncoherentKraus,
    IsCoherenceBreaking, amended] using result
