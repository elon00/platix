import LeanVerify.Invariants
namespace LeanVerify
theorem platix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : platixMint st amt val = none := by
  simp [platixMint, hLock]

theorem platix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * platixUnitCostWei) : platixMint st amt val = none := by
  unfold platixMint
  simp [Nat.not_le_of_lt hUnder]

theorem platix_zero_owner_rejected (st : ContractState) :
    platixAcceptOwner st 0 = none := by
  simp [platixAcceptOwner]
end LeanVerify
