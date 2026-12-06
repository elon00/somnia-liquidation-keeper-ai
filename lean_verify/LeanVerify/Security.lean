import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_liquidation_keeper_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_liquidation_keeper_aiMint st amt val = none := by
  simp [somnia_liquidation_keeper_aiMint, hLock]

theorem somnia_liquidation_keeper_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_liquidation_keeper_aiUnitCostWei) : somnia_liquidation_keeper_aiMint st amt val = none := by
  unfold somnia_liquidation_keeper_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_liquidation_keeper_ai_zero_owner_rejected (st : ContractState) :
    somnia_liquidation_keeper_aiAcceptOwner st 0 = none := by
  simp [somnia_liquidation_keeper_aiAcceptOwner]
end LeanVerify
