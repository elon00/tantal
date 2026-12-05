import LeanVerify.Transitions
namespace LeanVerify
def tantalSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tantalMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
