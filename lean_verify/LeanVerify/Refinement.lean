import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_intent_solver_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_intent_solver_aiMint ethmumbai_intent_solver_aiInit 2 (2 * ethmumbai_intent_solver_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_intent_solver_aiMint { ethmumbai_intent_solver_aiInit with locked := 2 } 1 ethmumbai_intent_solver_aiUnitCostWei = none := by decide
example : ethmumbai_intent_solver_aiAcceptOwner ethmumbai_intent_solver_aiInit 0 = none := by decide
end LeanVerify
