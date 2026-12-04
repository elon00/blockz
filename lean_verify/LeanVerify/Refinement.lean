import LeanVerify.Correctness
namespace LeanVerify
def blockzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blockzMint blockzInit 2 (2 * blockzUnitCostWei)).isSome = true := by decide
example : blockzMint { blockzInit with locked := 2 } 1 blockzUnitCostWei = none := by decide
example : blockzAcceptOwner blockzInit 0 = none := by decide
end LeanVerify
