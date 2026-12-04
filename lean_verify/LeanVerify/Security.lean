import LeanVerify.Invariants
namespace LeanVerify
theorem blockz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blockzMint st amt val = none := by
  simp [blockzMint, hLock]

theorem blockz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blockzUnitCostWei) : blockzMint st amt val = none := by
  unfold blockzMint
  simp [Nat.not_le_of_lt hUnder]

theorem blockz_zero_owner_rejected (st : ContractState) :
    blockzAcceptOwner st 0 = none := by
  simp [blockzAcceptOwner]
end LeanVerify
