import LeanVerify.Correctness
namespace LeanVerify
def dvpx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dvpx_kitMint dvpx_kitInit 2 (2 * dvpx_kitUnitCostWei)).isSome = true := by decide
example : dvpx_kitMint { dvpx_kitInit with locked := 2 } 1 dvpx_kitUnitCostWei = none := by decide
example : dvpx_kitAcceptOwner dvpx_kitInit 0 = none := by decide
end LeanVerify
