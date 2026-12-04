import LeanVerify.Transitions
namespace LeanVerify
def scopenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scopenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
