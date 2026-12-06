-- Grounded in beaver-block-builder (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def beaver_block_builderUnitCostWei : Nat := 100000
def beaver_block_builderMaxCap : Nat := 10000
def beaver_block_builderDecimals : Nat := 18
inductive BeaverBlockBuilderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
