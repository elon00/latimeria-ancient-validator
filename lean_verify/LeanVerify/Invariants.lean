import LeanVerify.Transitions
namespace LeanVerify
def latimeria_ancient_validatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= latimeria_ancient_validatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
