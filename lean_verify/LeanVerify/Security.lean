import LeanVerify.Invariants
namespace LeanVerify
theorem toknx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : toknxMint st amt val = none := by
  simp [toknxMint, hLock]

theorem toknx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * toknxUnitCostWei) : toknxMint st amt val = none := by
  unfold toknxMint
  simp [Nat.not_le_of_lt hUnder]

theorem toknx_zero_owner_rejected (st : ContractState) :
    toknxAcceptOwner st 0 = none := by
  simp [toknxAcceptOwner]
end LeanVerify
