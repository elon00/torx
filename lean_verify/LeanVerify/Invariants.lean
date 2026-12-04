import LeanVerify.Transitions
namespace LeanVerify
def torxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
