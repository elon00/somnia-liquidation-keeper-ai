import LeanVerify.Correctness
namespace LeanVerify
def somnia_liquidation_keeper_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_liquidation_keeper_aiMint somnia_liquidation_keeper_aiInit 2 (2 * somnia_liquidation_keeper_aiUnitCostWei)).isSome = true := by decide
example : somnia_liquidation_keeper_aiMint { somnia_liquidation_keeper_aiInit with locked := 2 } 1 somnia_liquidation_keeper_aiUnitCostWei = none := by decide
example : somnia_liquidation_keeper_aiAcceptOwner somnia_liquidation_keeper_aiInit 0 = none := by decide
end LeanVerify
