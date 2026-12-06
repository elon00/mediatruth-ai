import LeanVerify.Invariants
namespace LeanVerify
theorem mediatruth_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mediatruth_aiExecute st n c sig = none := by
  simp [mediatruth_aiExecute, hP]

theorem mediatruth_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mediatruth_aiExecute st n c false = none := by
  simp [mediatruth_aiExecute]

theorem mediatruth_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mediatruth_aiExecute st n c sig = none := by
  unfold mediatruth_aiExecute
  rw [hSeen]
  simp
end LeanVerify
