import LeanVerify.Invariants
namespace LeanVerify
theorem beaver_block_builder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : beaver_block_builderMint st amt val = none := by
  simp [beaver_block_builderMint, hLock]

theorem beaver_block_builder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * beaver_block_builderUnitCostWei) : beaver_block_builderMint st amt val = none := by
  unfold beaver_block_builderMint
  simp [Nat.not_le_of_lt hUnder]

theorem beaver_block_builder_zero_owner_rejected (st : ContractState) :
    beaver_block_builderAcceptOwner st 0 = none := by
  simp [beaver_block_builderAcceptOwner]
end LeanVerify
