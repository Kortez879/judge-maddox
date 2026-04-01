{
  "version": 3,
  "run_id": "{RUN_ID}",
  "topic": "{TOPIC}",
  "run_dir": "{RUN_DIR}",

  "phase": 0,
  "status": "setup",

  "prep_agent": {
    "r1": { "status": "pending", "agent_id": null, "briefings_written": false, "evidence_pack_written": false },
    "r2": {
      "status": "pending",
      "r2_prep_needed": null,
      "gate_reason": null,
      "path": null,
      "son_invocation": { "status": "pending", "agent_id": null, "briefing_written": false },
      "chadgbt_invocation": { "status": "pending", "agent_id": null, "briefing_written": false }
    }
  },

  "contestants": {
    "the-son": {
      "model": "sonnet",
      "launch": "agent",
      "round_1": { "status": "pending", "agent_id": null, "file_written": false, "sidecar_valid": null },
      "round_2": { "status": "pending", "agent_id": null, "launch_mode": null, "file_written": false, "sidecar_valid": null },
      "lightbulb": { "status": "pending", "agent_id": null, "launch_mode": null, "file_written": false }
    },
    "chadgbt": {
      "model": "codex",
      "launch": "codex-exec",
      "round_1": { "status": "pending", "file_written": false, "sidecar_valid": null },
      "round_2": { "status": "pending", "file_written": false, "sidecar_valid": null },
      "lightbulb": { "status": "pending", "file_written": false }
    }
  },

  "artifact_metrics": {
    "computed_by": "maddox",
    "entries": []
  },

  "phase_timing": [],

  "full_reads": [],
  "sidecar_fallbacks": [],
  "skipped_phases": [],
  "decision_log": [],

  "resume_rules": {
    "general": "Read phase and per-contestant status. Advance only when all contestants show complete for the current phase.",
    "one_contestant_failed": "Rerun ONLY the failed contestant. Do not re-run the completed one.",
    "the_son_rerun": "Check agent_id and launch_mode in state. Use SendMessage if agent is still alive, otherwise re-spawn a new Agent.",
    "chadgbt_rerun": "Always launch a fresh codex exec. No session persistence.",
    "post_resume": "After resume, verify BOTH outputs exist and pass validation before advancing."
  },

  "folders": {
    "maddox": "{RUN_DIR}/maddox",
    "the-son": "{RUN_DIR}/the-son",
    "chadgbt": "{RUN_DIR}/chadgbt"
  },

  "created_at": "{TIMESTAMP}",
  "updated_at": "{TIMESTAMP}"
}
