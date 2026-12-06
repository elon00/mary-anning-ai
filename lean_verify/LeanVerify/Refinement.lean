import LeanVerify.Correctness
namespace LeanVerify
def mary_anning_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (mary_anning_aiDisburse mary_anning_aiInitReserve 7 200).isSome = true := by decide
example : mary_anning_aiDisburse mary_anning_aiInitReserve 9 200 = none := by decide
example : mary_anning_aiDisburse mary_anning_aiInitReserve 7 600 = none := by decide
end LeanVerify
