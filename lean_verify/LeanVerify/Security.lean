import LeanVerify.Invariants
namespace LeanVerify
theorem planck_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : planckMint st amt val = none := by
  simp [planckMint, hLock]

theorem planck_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * planckUnitCostWei) : planckMint st amt val = none := by
  unfold planckMint
  simp [Nat.not_le_of_lt hUnder]

theorem planck_zero_owner_rejected (st : ContractState) :
    planckAcceptOwner st 0 = none := by
  simp [planckAcceptOwner]
end LeanVerify
