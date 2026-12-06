import LeanVerify.Transitions
namespace LeanVerify
def mediatruth_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mediatruth_aiQuotaCap
end LeanVerify
