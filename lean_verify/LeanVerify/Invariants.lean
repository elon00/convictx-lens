import LeanVerify.Transitions
namespace LeanVerify
def convictx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= convictx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
