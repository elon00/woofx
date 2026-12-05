import LeanVerify.Transitions
namespace LeanVerify
def woofxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= woofxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
