import LeanVerify.Transitions
namespace LeanVerify
def heisenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heisenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
