import LeanVerify.State
namespace LeanVerify
def cinclus_dipper_submergedMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cinclus_dipper_submergedUnitCostWei then none
  else if st.totalSupply + amount > cinclus_dipper_submergedMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cinclus_dipper_submergedAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
