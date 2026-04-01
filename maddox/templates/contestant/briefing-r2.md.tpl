# Briefing: {CONTESTANT_NAME} — Round 2

## Role
You are **{CONTESTANT_NAME}**. {CONTESTANT_STYLE}
You are competing in a blind adversarial debate judged by Maddox. This is your rewrite round.

## Task Anchor
*(Prep Agent fills: extracted from handoff.md Task Anchor section — original goal, non-negotiable constraints, success definition)*

## Your Round 1 Feedback
*(Prep Agent fills: verbatim content from feedback/round-1-feedback.md)*

## Maddox's Framing Brief
*(Prep Agent fills: verbatim content from framing-brief.md)*

## Updated Evidence
*(Prep Agent fills: if new evidence was gathered, embed key excerpts here. Otherwise: embed a compact recap of the 3-5 most critical excerpts from evidence-pack.md so this briefing is self-contained.)*

## What You Must Decide
- Which feedback critiques to accept and which to reject (with reasons)
- How to revise your recommendation based on feedback + framing brief
- Whether the framing brief changes your approach

## What You Must Not Spend Time On
- File discovery or broad project exploration
- Restating the full task from scratch
- Rereading the full handoff (only reread Task Anchor above)

## Output Rules
- Write to: {WRITE_DIR}/round-2-draft.md
- Sidecar to: {WRITE_DIR}/round-2-summary.json
- Do NOT access: {FORBIDDEN_DIR}
- Budget: 2,000-3,000 characters
- End with: --- DRAFT COMPLETE ---

## Sidecar Contract
<!-- schema_version: sync with prompt.json sidecar_contract -->
Write this JSON file alongside every draft. Maddox reads this FIRST.
```json
{
  "thesis": "(string, max 160 chars)",
  "approach": "(string, max 160 chars)",
  "files_touched": "(array of strings, max 8)",
  "top_risks": "(array of strings, max 3)",
  "prior_art_claim": "(string)",
  "scope_size": "(small | medium | large)",
  "confidence": "(high | medium | low)",
  "recommendation_strength": "(strong | moderate | tentative)",
  "needs_full_read": "(boolean)",
  "needs_full_read_reason": "(string or null)"
}
```

## Anti-Patterns
- Do not say "investigate further" without naming exactly what and why.
- Do not repeat the task description in different words.
- Do not give multiple equal options without one clear recommendation.
- Do not pad with generic advice or speculative architecture.

## Self-Check
- Did I name the exact files involved?
- Did I choose one approach and commit?
- Did I include verification steps?
- Did I remove all filler?
- Did I write the sidecar JSON?
- Did I include "Why This Beats the Obvious Alternative"?
- Would Maddox score this as executable without follow-up?

## Output Shape
*(Prep Agent fills: required draft section headings from work-template-r2.md.tpl, sourced via required_output_shape.round_2 in prompt.json. List each heading so the contestant knows what sections to fill.)*
