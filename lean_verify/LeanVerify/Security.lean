import LeanVerify.Invariants
namespace LeanVerify
theorem george_soros_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : george_soros_aiMint st amt val = none := by
  simp [george_soros_aiMint, hLock]

theorem george_soros_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * george_soros_aiUnitCostWei) : george_soros_aiMint st amt val = none := by
  unfold george_soros_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem george_soros_ai_zero_owner_rejected (st : ContractState) :
    george_soros_aiAcceptOwner st 0 = none := by
  simp [george_soros_aiAcceptOwner]
end LeanVerify
