import LeanVerify.Transitions
namespace LeanVerify
def vaultaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vaultaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
