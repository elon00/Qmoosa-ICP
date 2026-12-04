import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_icpWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosa_icpQuotaCap
end LeanVerify
