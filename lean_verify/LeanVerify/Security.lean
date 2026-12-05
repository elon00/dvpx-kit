import LeanVerify.Invariants
namespace LeanVerify
theorem dvpx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dvpx_kitMint st amt val = none := by
  simp [dvpx_kitMint, hLock]

theorem dvpx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dvpx_kitUnitCostWei) : dvpx_kitMint st amt val = none := by
  unfold dvpx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem dvpx_kit_zero_owner_rejected (st : ContractState) :
    dvpx_kitAcceptOwner st 0 = none := by
  simp [dvpx_kitAcceptOwner]
end LeanVerify
