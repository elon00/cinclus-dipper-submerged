import LeanVerify.Transitions
namespace LeanVerify
def cinclus_dipper_submergedSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cinclus_dipper_submergedMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
