import LeanVerify.Transitions
namespace LeanVerify
def planckSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= planckMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
