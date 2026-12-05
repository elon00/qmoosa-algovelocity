import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_algovelocity_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosa_algovelocityExecute st n c sig = none := by
  simp [qmoosa_algovelocityExecute, hP]

theorem qmoosa_algovelocity_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosa_algovelocityExecute st n c false = none := by
  simp [qmoosa_algovelocityExecute]

theorem qmoosa_algovelocity_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosa_algovelocityExecute st n c sig = none := by
  unfold qmoosa_algovelocityExecute
  rw [hSeen]
  simp
end LeanVerify
