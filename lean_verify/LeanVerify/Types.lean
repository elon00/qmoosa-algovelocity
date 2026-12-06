-- Grounded in qmoosa-algovelocity (src/main.rs, contracts/algovelocity_app.py, src/algorand_x402_gateway.py, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_algovelocityQuotaCap : Nat := 10000
def qmoosa_algovelocityEpochUnit : Nat := 100000
inductive QmoosaAlgovelocityStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
