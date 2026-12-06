import LeanVerify.Security
namespace LeanVerify
theorem beaver_block_builder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : beaver_block_builderMint st amt val = some st') :
    st'.totalSupply <= beaver_block_builderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold beaver_block_builderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem beaver_block_builder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : beaver_block_builderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold beaver_block_builderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
