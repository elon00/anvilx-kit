import LeanVerify.Transitions
namespace LeanVerify
def anvilx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anvilx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
