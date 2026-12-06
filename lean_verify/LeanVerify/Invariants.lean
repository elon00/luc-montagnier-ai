import LeanVerify.Transitions
namespace LeanVerify
def luc_montagnier_aiCurvePrice (supply : Nat) : Nat :=
  luc_montagnier_aiInitialPrice + luc_montagnier_aiSlope * supply
end LeanVerify
