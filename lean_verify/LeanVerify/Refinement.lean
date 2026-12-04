import LeanVerify.Correctness
namespace LeanVerify
def diffprivInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diffprivMint diffprivInit 2 (2 * diffprivUnitCostWei)).isSome = true := by decide
example : diffprivMint { diffprivInit with locked := 2 } 1 diffprivUnitCostWei = none := by decide
example : diffprivAcceptOwner diffprivInit 0 = none := by decide
end LeanVerify
