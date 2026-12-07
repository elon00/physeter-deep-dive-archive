-- Grounded in physeter-deep-dive-archive (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def physeter_deep_dive_archiveUnitCostWei : Nat := 100000
def physeter_deep_dive_archiveMaxCap : Nat := 10000
def physeter_deep_dive_archiveDecimals : Nat := 18
inductive PhyseterDeepDiveArchiveErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
