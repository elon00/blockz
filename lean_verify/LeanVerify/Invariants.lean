import LeanVerify.Transitions
namespace LeanVerify
def blockzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blockzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
