import LeanVerify.Invariants
namespace LeanVerify
theorem syria_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : syria_sovereign_aiExecute st n c sig = none := by
  simp [syria_sovereign_aiExecute, hP]

theorem syria_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    syria_sovereign_aiExecute st n c false = none := by
  simp [syria_sovereign_aiExecute]

theorem syria_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : syria_sovereign_aiExecute st n c sig = none := by
  unfold syria_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
