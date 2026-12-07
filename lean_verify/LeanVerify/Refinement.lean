import LeanVerify.Correctness
namespace LeanVerify
def cinclus_dipper_submergedInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cinclus_dipper_submergedMint cinclus_dipper_submergedInit 2 (2 * cinclus_dipper_submergedUnitCostWei)).isSome = true := by decide
example : cinclus_dipper_submergedMint { cinclus_dipper_submergedInit with locked := 2 } 1 cinclus_dipper_submergedUnitCostWei = none := by decide
example : cinclus_dipper_submergedAcceptOwner cinclus_dipper_submergedInit 0 = none := by decide
end LeanVerify
