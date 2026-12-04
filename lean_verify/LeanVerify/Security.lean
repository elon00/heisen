import LeanVerify.Invariants
namespace LeanVerify
theorem heisen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heisenMint st amt val = none := by
  simp [heisenMint, hLock]

theorem heisen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heisenUnitCostWei) : heisenMint st amt val = none := by
  unfold heisenMint
  simp [Nat.not_le_of_lt hUnder]

theorem heisen_zero_owner_rejected (st : ContractState) :
    heisenAcceptOwner st 0 = none := by
  simp [heisenAcceptOwner]
end LeanVerify
