import LeanVerify.Invariants
namespace LeanVerify
theorem scopen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scopenMint st amt val = none := by
  simp [scopenMint, hLock]

theorem scopen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scopenUnitCostWei) : scopenMint st amt val = none := by
  unfold scopenMint
  simp [Nat.not_le_of_lt hUnder]

theorem scopen_zero_owner_rejected (st : ContractState) :
    scopenAcceptOwner st 0 = none := by
  simp [scopenAcceptOwner]
end LeanVerify
