import LeanVerify.Transitions
namespace LeanVerify
def platixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= platixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
