import LeanVerify.Transitions
namespace LeanVerify
def voltax_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltax_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
