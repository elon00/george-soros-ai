import LeanVerify.Transitions
namespace LeanVerify
def george_soros_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= george_soros_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
