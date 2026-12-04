import LeanVerify.Transitions
namespace LeanVerify
def diffprivSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diffprivMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
