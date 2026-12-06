import LeanVerify.Security
namespace LeanVerify
theorem cinclus_dipper_submerged_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cinclus_dipper_submergedMint st amt val = some st') :
    st'.totalSupply <= cinclus_dipper_submergedMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cinclus_dipper_submergedMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cinclus_dipper_submerged_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cinclus_dipper_submergedMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cinclus_dipper_submergedMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
