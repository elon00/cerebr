import LeanVerify.Invariants
namespace LeanVerify
theorem cerebr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerebrMint st amt val = none := by
  simp [cerebrMint, hLock]

theorem cerebr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerebrUnitCostWei) : cerebrMint st amt val = none := by
  unfold cerebrMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerebr_zero_owner_rejected (st : ContractState) :
    cerebrAcceptOwner st 0 = none := by
  simp [cerebrAcceptOwner]
end LeanVerify
