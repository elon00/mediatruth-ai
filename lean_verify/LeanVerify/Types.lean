-- Grounded in mediatruth-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def mediatruth_aiQuotaCap : Nat := 10000
def mediatruth_aiEpochUnit : Nat := 100000
inductive MediatruthAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
