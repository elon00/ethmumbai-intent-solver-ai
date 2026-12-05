-- Grounded in ethmumbai-intent-solver-ai (contracts/EMSOLVEProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_intent_solver_aiUnitCostWei : Nat := 100000
def ethmumbai_intent_solver_aiMaxCap : Nat := 10000
def ethmumbai_intent_solver_aiDecimals : Nat := 9
inductive EthmumbaiIntentSolverAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
