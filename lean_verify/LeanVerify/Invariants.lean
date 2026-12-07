import LeanVerify.Transitions
namespace LeanVerify
def beaver_block_builderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= beaver_block_builderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
