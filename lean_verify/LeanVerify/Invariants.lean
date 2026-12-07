import LeanVerify.Transitions
namespace LeanVerify
def syria_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= syria_sovereign_aiQuotaCap
end LeanVerify
