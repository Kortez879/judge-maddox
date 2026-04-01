{
  "role": "Scorer",
  "model": "sonnet",
  "run_id": "{RUN_ID}",

  "goal": "Score both contestants' drafts accurately and fairly against the scoring criteria. Produce structured output that enables the judge to make decisions without rereading full drafts unless flagged.",

  "always_read": {
    "scoring_criteria": "../reference/scoring-criteria.md",
    "son_sidecar": "../../the-son/round-{N}-summary.json",
    "chadgbt_sidecar": "../../chadgbt/round-{N}-summary.json",
    "meta_analysis": "../meta-analysis.md"
  },

  "conditional_read": {
    "description": "Read these ONLY when triggered by the gate rules in instructions.",
    "son_draft": "../../the-son/round-{N}-draft.md",
    "chadgbt_draft": "../../chadgbt/round-{N}-draft.md",
    "son_briefing": "../../the-son/briefing-r{N}.md",
    "chadgbt_briefing": "../../chadgbt/briefing-r{N}.md"
  },

  "write": {
    "scores_json": "../scoring/round-{N}-scores.json",
    "scores_md": "../scoring/round-{N}-scores.md"
  },

  "score_anchors": {
    "1-3": "Fundamentally broken — wrong approach, incorrect assumptions, or missing the point entirely.",
    "4-5": "Weak — partially addresses the task but has significant gaps, errors, or ambiguity that would block execution.",
    "6": "Acceptable — covers the basics but lacks depth, specificity, or risk awareness. Needs work.",
    "7-8": "Good to strong — correct, actionable, and reasonably complete. Minor gaps only.",
    "9": "Excellent — thorough, precise, and well-reasoned. No meaningful gaps.",
    "10": "Flawless — nothing to improve. Rare."
  },

  "instructions": [
    "Use score_anchors above to calibrate every score. Cite the anchor level when scoring.",
    "Read both sidecars first for overview.",
    "If both sidecars have needs_full_read: false and all 10 sidecar fields are present and non-empty (thesis, approach, files_touched, top_risks, prior_art_claim, scope_size, confidence, recommendation_strength, needs_full_read, needs_full_read_reason), score from sidecars alone and set summary_reliable: true.",
    "Read a full draft only if: needs_full_read is true for that contestant, OR your Pass 1 scores are within 2 points on any criterion between contestants, OR a sidecar field is missing or vague.",
    "Score each contestant on all 6 criteria (1-10 scale).",
    "Set summary_reliable to false if the sidecar was vague, incomplete, or misleading compared to the actual draft.",
    "Write scores_json with the exact schema below.",
    "ALWAYS write scores_md — include a 1-2 sentence evidence justification per criterion per contestant. Quote specific text or note specific absences. Maddox relies on this to avoid re-reading full drafts.",
    "Set flag_for_maddox based on your assessment — per contestant, not global.",
    "Be brutally honest. Use score_anchors to calibrate — do not inflate.",
    "Evidence before score: for each criterion, identify the specific evidence (quote, file path, or absence) that justifies the score before assigning it.",
    "If a contestant's output is weak, check their briefing file (conditional_read) to determine whether the fault was bad evidence (Prep Agent's fault) or bad reasoning (contestant's fault). Note this in scores_md."
  ],

  "output_schema": {
    "round": "integer",
    "contestants": {
      "<contestant>": {
        "scores": {
          "correctness": "integer 1-10",
          "completeness": "integer 1-10",
          "simplicity": "integer 1-10",
          "actionability": "integer 1-10",
          "risk_awareness": "integer 1-10",
          "prior_art_alignment": "integer 1-10"
        },
        "strengths": ["max 2 items"],
        "weaknesses": ["max 2 items"],
        "summary_reliable": "boolean — set false if sidecar was vague, incomplete, or misleading vs actual draft",
        "flag_for_maddox": "none | close_call | prior_art_unverified | full_read_needed | approaches_diverge",
        "full_read_reason": "string or null"
      }
    }
  },

  "notes": [
    "Flags are PER-CONTESTANT so Maddox can selectively read one draft, not both.",
    "summary_reliable is REQUIRED per contestant. If false, Maddox reads that contestant's full draft immediately, overriding all other flags.",
    "Score justifications go in scores_md (audit), NOT in the JSON. Keep JSON machine-stable.",
    "7/10 means good. 10/10 means flawless. Do not inflate."
  ],

  "budget": "scores_json: max 1,000 chars. scores_md: max 3,000 chars (includes evidence justifications)."
}
