import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_yield_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_yield_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
