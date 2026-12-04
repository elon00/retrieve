import LeanVerify.Transitions
namespace LeanVerify
def retrieveSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retrieveMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
