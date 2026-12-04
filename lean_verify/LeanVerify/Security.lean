import LeanVerify.Invariants
namespace LeanVerify
theorem torx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torxMint st amt val = none := by
  simp [torxMint, hLock]

theorem torx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torxUnitCostWei) : torxMint st amt val = none := by
  unfold torxMint
  simp [Nat.not_le_of_lt hUnder]

theorem torx_zero_owner_rejected (st : ContractState) :
    torxAcceptOwner st 0 = none := by
  simp [torxAcceptOwner]
end LeanVerify
