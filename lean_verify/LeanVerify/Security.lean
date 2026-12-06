import LeanVerify.Invariants
namespace LeanVerify
theorem solaris_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solaris_kitMint st amt val = none := by
  simp [solaris_kitMint, hLock]

theorem solaris_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solaris_kitUnitCostWei) : solaris_kitMint st amt val = none := by
  unfold solaris_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem solaris_kit_zero_owner_rejected (st : ContractState) :
    solaris_kitAcceptOwner st 0 = none := by
  simp [solaris_kitAcceptOwner]
end LeanVerify
