import LeanVerify.Transitions
namespace LeanVerify
def insurex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= insurex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
