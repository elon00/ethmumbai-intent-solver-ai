import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_intent_solver_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_intent_solver_aiMint st amt val = none := by
  simp [ethmumbai_intent_solver_aiMint, hLock]

theorem ethmumbai_intent_solver_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_intent_solver_aiUnitCostWei) : ethmumbai_intent_solver_aiMint st amt val = none := by
  unfold ethmumbai_intent_solver_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_intent_solver_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_intent_solver_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_intent_solver_aiAcceptOwner]
end LeanVerify
