import LeanVerify.Invariants
namespace LeanVerify
theorem flashq_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashq_kitMint st amt val = none := by
  simp [flashq_kitMint, hLock]

theorem flashq_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashq_kitUnitCostWei) : flashq_kitMint st amt val = none := by
  unfold flashq_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashq_kit_zero_owner_rejected (st : ContractState) :
    flashq_kitAcceptOwner st 0 = none := by
  simp [flashq_kitAcceptOwner]
end LeanVerify
