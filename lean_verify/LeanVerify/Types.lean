-- Grounded in Qmoosa-ICP (canisters/agent_orchestrator/main.mo, canisters/automation/main.mo, canisters/conway_engine/main.mo, canisters/dao_governance/main.mo)
namespace LeanVerify
def qmoosa_icpQuotaCap : Nat := 10000
def qmoosa_icpEpochUnit : Nat := 100000
inductive QmoosaIcpStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
