import LeanVerify.Transitions
namespace LeanVerify
def delphiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
