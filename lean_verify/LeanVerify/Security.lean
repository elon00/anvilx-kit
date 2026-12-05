import LeanVerify.Invariants
namespace LeanVerify
theorem anvilx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anvilx_kitMint st amt val = none := by
  simp [anvilx_kitMint, hLock]

theorem anvilx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anvilx_kitUnitCostWei) : anvilx_kitMint st amt val = none := by
  unfold anvilx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem anvilx_kit_zero_owner_rejected (st : ContractState) :
    anvilx_kitAcceptOwner st 0 = none := by
  simp [anvilx_kitAcceptOwner]
end LeanVerify
