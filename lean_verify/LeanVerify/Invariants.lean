import LeanVerify.Transitions
namespace LeanVerify
def physeter_deep_dive_archiveSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physeter_deep_dive_archiveMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
