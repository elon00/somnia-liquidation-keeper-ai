import LeanVerify.State
namespace LeanVerify
def somnia_liquidation_keeper_aiMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * somnia_liquidation_keeper_aiUnitCostWei then none
  else if st.totalSupply + amount > somnia_liquidation_keeper_aiMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def somnia_liquidation_keeper_aiAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
