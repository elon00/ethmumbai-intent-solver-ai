import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_intent_solver_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_intent_solver_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
