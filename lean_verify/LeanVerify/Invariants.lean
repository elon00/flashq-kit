import LeanVerify.Transitions
namespace LeanVerify
def flashq_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashq_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
