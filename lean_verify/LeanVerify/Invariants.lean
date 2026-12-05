import LeanVerify.Transitions
namespace LeanVerify
def mythrilx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mythrilx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
