import LeanVerify.Transitions
namespace LeanVerify
def avenueSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= avenueMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
