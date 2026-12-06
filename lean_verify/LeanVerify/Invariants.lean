import LeanVerify.Transitions
namespace LeanVerify
def somnia_liquidation_keeper_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_liquidation_keeper_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
