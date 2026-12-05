import LeanVerify.Correctness
namespace LeanVerify
def bernhard_riemann_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (bernhard_riemann_aiDisburse bernhard_riemann_aiInitReserve 7 200).isSome = true := by decide
example : bernhard_riemann_aiDisburse bernhard_riemann_aiInitReserve 9 200 = none := by decide
example : bernhard_riemann_aiDisburse bernhard_riemann_aiInitReserve 7 600 = none := by decide
end LeanVerify
