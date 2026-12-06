import LeanVerify.Transitions
namespace LeanVerify
def secgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= secgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
