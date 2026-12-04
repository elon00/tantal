import LeanVerify.Invariants
namespace LeanVerify
theorem tantal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tantalMint st amt val = none := by
  simp [tantalMint, hLock]

theorem tantal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tantalUnitCostWei) : tantalMint st amt val = none := by
  unfold tantalMint
  simp [Nat.not_le_of_lt hUnder]

theorem tantal_zero_owner_rejected (st : ContractState) :
    tantalAcceptOwner st 0 = none := by
  simp [tantalAcceptOwner]
end LeanVerify
