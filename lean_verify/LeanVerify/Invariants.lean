import LeanVerify.Transitions
namespace LeanVerify
def bernhard_riemann_aiCurvePrice (supply : Nat) : Nat :=
  bernhard_riemann_aiInitialPrice + bernhard_riemann_aiSlope * supply
end LeanVerify
