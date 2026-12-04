import LeanVerify.Correctness
namespace LeanVerify
def scopenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scopenMint scopenInit 2 (2 * scopenUnitCostWei)).isSome = true := by decide
example : scopenMint { scopenInit with locked := 2 } 1 scopenUnitCostWei = none := by decide
example : scopenAcceptOwner scopenInit 0 = none := by decide
end LeanVerify
