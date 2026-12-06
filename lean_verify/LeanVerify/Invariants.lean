import LeanVerify.Transitions
namespace LeanVerify
def solaris_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solaris_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
