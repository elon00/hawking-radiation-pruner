import LeanVerify.Transitions
namespace LeanVerify
def hawking_radiation_prunerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hawking_radiation_prunerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
