import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_icp_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosa_icpExecute st n c sig = none := by
  simp [qmoosa_icpExecute, hP]

theorem qmoosa_icp_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosa_icpExecute st n c false = none := by
  simp [qmoosa_icpExecute]

theorem qmoosa_icp_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosa_icpExecute st n c sig = none := by
  unfold qmoosa_icpExecute
  rw [hSeen]
  simp
end LeanVerify
