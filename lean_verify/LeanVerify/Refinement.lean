import LeanVerify.Correctness
namespace LeanVerify
def luc_montagnier_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (luc_montagnier_aiDisburse luc_montagnier_aiInitReserve 7 200).isSome = true := by decide
example : luc_montagnier_aiDisburse luc_montagnier_aiInitReserve 9 200 = none := by decide
example : luc_montagnier_aiDisburse luc_montagnier_aiInitReserve 7 600 = none := by decide
end LeanVerify
