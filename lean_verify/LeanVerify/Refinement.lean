import LeanVerify.Correctness
namespace LeanVerify
def toknxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (toknxMint toknxInit 2 (2 * toknxUnitCostWei)).isSome = true := by decide
example : toknxMint { toknxInit with locked := 2 } 1 toknxUnitCostWei = none := by decide
example : toknxAcceptOwner toknxInit 0 = none := by decide
end LeanVerify
