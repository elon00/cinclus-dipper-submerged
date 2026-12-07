import LeanVerify.Invariants
namespace LeanVerify
theorem cinclus_dipper_submerged_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cinclus_dipper_submergedMint st amt val = none := by
  simp [cinclus_dipper_submergedMint, hLock]

theorem cinclus_dipper_submerged_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cinclus_dipper_submergedUnitCostWei) : cinclus_dipper_submergedMint st amt val = none := by
  unfold cinclus_dipper_submergedMint
  simp [Nat.not_le_of_lt hUnder]

theorem cinclus_dipper_submerged_zero_owner_rejected (st : ContractState) :
    cinclus_dipper_submergedAcceptOwner st 0 = none := by
  simp [cinclus_dipper_submergedAcceptOwner]
end LeanVerify
