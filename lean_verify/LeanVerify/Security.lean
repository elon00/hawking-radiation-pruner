import LeanVerify.Invariants
namespace LeanVerify
theorem hawking_radiation_pruner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hawking_radiation_prunerMint st amt val = none := by
  simp [hawking_radiation_prunerMint, hLock]

theorem hawking_radiation_pruner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hawking_radiation_prunerUnitCostWei) : hawking_radiation_prunerMint st amt val = none := by
  unfold hawking_radiation_prunerMint
  simp [Nat.not_le_of_lt hUnder]

theorem hawking_radiation_pruner_zero_owner_rejected (st : ContractState) :
    hawking_radiation_prunerAcceptOwner st 0 = none := by
  simp [hawking_radiation_prunerAcceptOwner]
end LeanVerify
