import LeanVerify.Transitions
namespace LeanVerify
def pluto_dark_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pluto_dark_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
