import LeanVerify.Transitions
namespace LeanVerify
def toknxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= toknxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
