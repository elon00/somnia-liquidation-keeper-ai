-- Grounded in somnia-liquidation-keeper-ai (contracts/SOMLIQProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_liquidation_keeper_aiUnitCostWei : Nat := 100000
def somnia_liquidation_keeper_aiMaxCap : Nat := 10000
def somnia_liquidation_keeper_aiDecimals : Nat := 9
inductive SomniaLiquidationKeeperAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
