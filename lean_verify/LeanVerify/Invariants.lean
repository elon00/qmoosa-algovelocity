import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_algovelocityWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosa_algovelocityQuotaCap
end LeanVerify
