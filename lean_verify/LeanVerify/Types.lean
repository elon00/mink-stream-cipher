-- Grounded in mink-stream-cipher (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def mink_stream_cipherUnitCostWei : Nat := 100000
def mink_stream_cipherMaxCap : Nat := 10000
def mink_stream_cipherDecimals : Nat := 18
inductive MinkStreamCipherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
