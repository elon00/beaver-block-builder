import LeanVerify.Correctness
namespace LeanVerify
def beaver_block_builderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (beaver_block_builderMint beaver_block_builderInit 2 (2 * beaver_block_builderUnitCostWei)).isSome = true := by decide
example : beaver_block_builderMint { beaver_block_builderInit with locked := 2 } 1 beaver_block_builderUnitCostWei = none := by decide
example : beaver_block_builderAcceptOwner beaver_block_builderInit 0 = none := by decide
end LeanVerify
