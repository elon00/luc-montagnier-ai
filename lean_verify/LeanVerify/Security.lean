import LeanVerify.Invariants
namespace LeanVerify
theorem luc_montagnier_ai_curve_price_nonzero (supply : Nat) :
    luc_montagnier_aiCurvePrice supply > 0 := by
  unfold luc_montagnier_aiCurvePrice luc_montagnier_aiInitialPrice
  omega

theorem luc_montagnier_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : luc_montagnier_aiDisburse st caller amt = none := by
  simp [luc_montagnier_aiDisburse, hAuth]

theorem luc_montagnier_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : luc_montagnier_aiDisburse st caller amt = none := by
  unfold luc_montagnier_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
