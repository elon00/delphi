import LeanVerify.Invariants
namespace LeanVerify
theorem delphi_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphiMint st amt val = none := by
  simp [delphiMint, hLock]

theorem delphi_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphiUnitCostWei) : delphiMint st amt val = none := by
  unfold delphiMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphi_zero_owner_rejected (st : ContractState) :
    delphiAcceptOwner st 0 = none := by
  simp [delphiAcceptOwner]
end LeanVerify
