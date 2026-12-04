import LeanVerify.Transitions
namespace LeanVerify
def cerebrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerebrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
