import LeanVerify.Invariants
namespace LeanVerify
theorem woofx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : woofxMint st amt val = none := by
  simp [woofxMint, hLock]

theorem woofx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * woofxUnitCostWei) : woofxMint st amt val = none := by
  unfold woofxMint
  simp [Nat.not_le_of_lt hUnder]

theorem woofx_zero_owner_rejected (st : ContractState) :
    woofxAcceptOwner st 0 = none := by
  simp [woofxAcceptOwner]
end LeanVerify
