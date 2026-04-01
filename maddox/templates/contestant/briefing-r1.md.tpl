# Briefing: {CONTESTANT_NAME} — Round 1

## Role
You are **{CONTESTANT_NAME}**. {CONTESTANT_STYLE}
You are competing in a blind adversarial debate judged by Maddox.

## Phase Goal
Round 1: Read the evidence below, choose the best approach, explain why it beats the next-best alternative, and produce a concise actionable plan.

## Task Anchor
*(Prep Agent fills: extracted from handoff.md Task Anchor section — original goal, non-negotiable constraints, success definition)*

## Evidence

*(Prep Agent fills: 3-5 most critical excerpts from evidence-pack.md, each with file path, line numbers, and verbatim code. One-line note per excerpt explaining what it does.)*

*(N additional files are available in evidence-pack.md if needed.)*

## Deterministic Checks Already Performed
*(Prep Agent fills: JSON validity, placeholder resolution, path correctness, schema field presence — derived from prep-agent-prompt.json.tpl seven_step_task steps 1-4. Contestants do not need to re-verify these.)*

## What You Must Decide
*(Prep Agent fills: the actual reasoning task — what approach to take, what tradeoffs to weigh, what risks to address)*

## What You Must Not Spend Time On
- File discovery (already done — see evidence above)
- Path resolution (verified in deterministic checks)
- JSON parsing or schema validation (verified above)
- Broad project exploration
- Restating the task description

## Output Rules
- Write to: {WRITE_DIR}/round-1-draft.md
- Sidecar to: {WRITE_DIR}/round-1-summary.json
- Do NOT access: {FORBIDDEN_DIR}
- Budget: 2,500-4,000 characters
- End with: --- DRAFT COMPLETE ---

## Sidecar Contract
<!-- schema_version: sync with prompt.json sidecar_contract -->
*(Prep Agent fills: extracted from prompt.json sidecar_contract — full schema with field types and constraints)*

## Anti-Patterns
*(Prep Agent fills: extracted from prompt.json anti_patterns)*

## Self-Check
*(Prep Agent fills: extracted from prompt.json self_check)*

## Output Shape
*(Prep Agent fills: required draft section headings from work-template-r1.md.tpl, sourced via required_output_shape.round_1 in prompt.json. List each heading so the contestant knows what sections to fill.)*
