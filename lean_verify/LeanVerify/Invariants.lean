import LeanVerify.Transitions
namespace LeanVerify
def dominica_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= dominica_sovereign_aiQuotaCap
end LeanVerify
