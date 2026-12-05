-- Grounded in george-soros-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def george_soros_aiUnitCostWei : Nat := 1
def george_soros_aiMaxCap : Nat := 10000
def george_soros_aiDecimals : Nat := 9
inductive GeorgeSorosAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
