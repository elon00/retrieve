import LeanVerify.Correctness
namespace LeanVerify
def retrieveInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (retrieveMint retrieveInit 2 (2 * retrieveUnitCostWei)).isSome = true := by decide
example : retrieveMint { retrieveInit with locked := 2 } 1 retrieveUnitCostWei = none := by decide
example : retrieveAcceptOwner retrieveInit 0 = none := by decide
end LeanVerify
