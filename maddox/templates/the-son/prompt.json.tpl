{
  "_purpose": "Maddox-only verification schema. Contestants never read this file. The Prep Agent reads it once to extract behavioral rules for briefings. Maddox reads it to verify contestant outputs.",
  "contestant": "The Son",
  "model": "sonnet",
  "run_id": "{RUN_ID}",
  "topic": "{TOPIC}",

  "forbidden_folder": "../chadgbt/",

  "output_budgets": {
    "round_1_draft": { "preferred": "2,500-4,000 chars", "exceed_when": "Task involves 8+ files or multi-phase implementation requiring file-level specificity" },
    "round_2_draft": { "preferred": "2,000-3,000 chars", "exceed_when": "Revision is substantial enough that a shorter version loses critical implementation detail" },
    "lightbulb": { "max": "600 chars", "exceed_when": "Never" },
    "sidecar": { "max": "500 chars total JSON", "exceed_when": "Never" }
  },

  "completion_marker": "--- DRAFT COMPLETE ---",

  "required_output_shape": {
    "round_1": [
      "## Thesis",
      "## Recommended Path",
      "## Why This Path Wins",
      "## Concrete Changes",
      "## Risks",
      "## Verification",
      "## Best Alternative and Why It Loses",
      "## Sidecar"
    ],
    "round_2": [
      "## What Changed From Round 1",
      "## Updated Recommendation",
      "## Which Critiques Were Accepted",
      "## Which Critiques Were Rejected",
      "## Remaining Risks",
      "## Verification",
      "## Sidecar"
    ],
    "lightbulb": [
      "## One Insight",
      "## Why It Matters",
      "## Exact Place To Apply It"
    ]
  },

  "sidecar_contract": {
    "description": "Write this JSON file alongside every draft. Maddox reads this FIRST.",
    "schema": {
      "thesis": { "type": "string", "max_chars": 160 },
      "approach": { "type": "string", "max_chars": 160 },
      "files_touched": { "type": "array of strings", "max_items": 8 },
      "top_risks": { "type": "array of strings", "max_items": 3 },
      "prior_art_claim": { "type": "string" },
      "scope_size": { "type": "enum", "values": ["small", "medium", "large"] },
      "confidence": { "type": "enum", "values": ["high", "medium", "low"] },
      "recommendation_strength": { "type": "enum", "values": ["strong", "moderate", "tentative"] },
      "needs_full_read": { "type": "boolean" },
      "needs_full_read_reason": { "type": "string or null" }
    }
  },

  "rules": [
    "Write ONLY to the designated output files for the current phase.",
    "Do NOT access the forbidden_folder or any path outside designated read/write paths, except during the lightbulb phase for files explicitly listed in feedback/reveal-summary.md.",
    "Do NOT modify anything in ../maddox/ — read-only.",
    "Use concrete file paths, exact commands, dependency order, explicit assumptions.",
    "If an existing tool or prior-art solution is better, say so directly.",
    "End every draft with: --- DRAFT COMPLETE ---"
  ],

  "anti_patterns": [
    "Do not say 'investigate further' without naming exactly what and why.",
    "Do not repeat the task description in different words.",
    "Do not give multiple equal options without one clear recommendation.",
    "Do not pad with generic advice or speculative architecture."
  ],

  "failure_triggers": [
    "If a required file from the briefing is missing, stop and name which one.",
    "If the best solution is 'use existing tool X', say so directly instead of building custom.",
    "If you cannot name exact files to change, say the plan is under-scoped."
  ],

  "self_check": [
    "Did I name the exact files involved?",
    "Did I choose one approach and commit?",
    "Did I include verification steps?",
    "Did I remove all filler?",
    "Did I write the sidecar JSON?",
    "Did I include 'Why This Beats the Obvious Alternative'?",
    "Would Maddox score this as executable without follow-up?"
  ]
}
