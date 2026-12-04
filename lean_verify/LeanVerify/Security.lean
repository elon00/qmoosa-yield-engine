import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_yield_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_yield_engineMint st amt val = none := by
  simp [qmoosa_yield_engineMint, hLock]

theorem qmoosa_yield_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_yield_engineUnitCostWei) : qmoosa_yield_engineMint st amt val = none := by
  unfold qmoosa_yield_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_yield_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_yield_engineAcceptOwner st 0 = none := by
  simp [qmoosa_yield_engineAcceptOwner]
end LeanVerify
