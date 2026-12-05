import LeanVerify.Invariants
namespace LeanVerify
theorem mary_anning_ai_curve_price_nonzero (supply : Nat) :
    mary_anning_aiCurvePrice supply > 0 := by
  unfold mary_anning_aiCurvePrice mary_anning_aiInitialPrice
  omega

theorem mary_anning_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : mary_anning_aiDisburse st caller amt = none := by
  simp [mary_anning_aiDisburse, hAuth]

theorem mary_anning_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : mary_anning_aiDisburse st caller amt = none := by
  unfold mary_anning_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
