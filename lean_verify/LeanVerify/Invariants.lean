import LeanVerify.Transitions
namespace LeanVerify
def grothx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grothx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
