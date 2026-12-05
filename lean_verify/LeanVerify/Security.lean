import LeanVerify.Invariants
namespace LeanVerify
theorem bernhard_riemann_ai_curve_price_nonzero (supply : Nat) :
    bernhard_riemann_aiCurvePrice supply > 0 := by
  unfold bernhard_riemann_aiCurvePrice bernhard_riemann_aiInitialPrice
  omega

theorem bernhard_riemann_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : bernhard_riemann_aiDisburse st caller amt = none := by
  simp [bernhard_riemann_aiDisburse, hAuth]

theorem bernhard_riemann_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : bernhard_riemann_aiDisburse st caller amt = none := by
  unfold bernhard_riemann_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
