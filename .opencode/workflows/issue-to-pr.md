# Workflow: HITL Architecture Iteration to PR

## Goal

Convert an architecture-aligned Flutter task into a small implementation branch and PR without breaking package boundaries, using strict Human-in-the-Loop (HITL) checkpoints.

## Trigger

User provides one of:

- GitHub issue number or URL
- A phase task from `ARCHITECTURE.md`
- A scoped request (e.g., "implement core Result and Failure")

## HITL Rules (mandatory)

For every feature/task:

1. Orchestrator must stop after each phase and return:
   - concise summary of current state
   - explicit questions/decision points for the user
2. No implementation may start without explicit user approval phrase (e.g. "approved", "dale", "go", "implement").
3. If user requests plan changes, return to planning iteration and ask again for approval.
4. After implementation, orchestrator must present results and ask whether to:
   - accept as-is
   - request changes
   - run review
5. Reviewer output must be discussed with user before final closure.
6. Task closes only after explicit user confirmation.

## Phase 0 - Intake

Orchestrator must:

1. Read issue/request.
2. Retrieve Engram memory.
3. Inspect relevant package boundaries.
4. Map request to architecture phase.
5. Summarize understanding and constraints.
6. Ask clarifying questions if any requirement is ambiguous.

HITL stop:

- Provide intake summary.
- Ask: "Do you confirm this scope for boundary check and planning?"
- Wait for explicit confirmation.

## Phase 1 - Boundary Check

Before planning implementation:

1. Identify target package(s).
2. List allowed dependencies for those package(s).
3. List forbidden imports for this task.
4. Confirm no business logic leaks into `lib` app root.

HITL stop:

- Provide boundary matrix (allowed/forbidden imports).
- Ask: "Do you approve these boundaries for planning?"
- Wait for explicit confirmation.

## Phase 2 - Plan Draft

Plan must include:

- Objective
- Architectural fit
- Files expected to change
- Small step-by-step tasks
- Tests to add/update
- Risks and rollback

HITL stop:

- Present plan version (v1, v2, ...).
- Ask focused questions (unknowns, tradeoffs, test depth).
- Ask: "Do you approve this plan for implementation handoff?"
- Wait for explicit confirmation.

## Phase 3 - Plan Iteration

If user requests changes:

1. Update plan.
2. Highlight delta from previous version.
3. Re-check boundaries impacted by the delta.
4. Re-ask explicit approval.

## Phase 4 - Implementation (subagent)

Implementation-subagent receives:

- Approved scoped plan
- Package boundaries
- Constraints and forbidden dependencies

Implementation must remain in scope and keep imports compliant.

HITL stop:

- Orchestrator summarizes subagent output:
  - files changed
  - behavior delivered
  - tests/commands
  - known limitations
- Ask: "What changes do you want before review?"

## Phase 5 - Validation

Run and report:

- Static analysis
- Relevant tests for changed packages
- Basic monorepo sanity checks

HITL stop:

- Share pass/fail evidence.
- Ask: "Proceed to reviewer pass?"
- Wait for explicit confirmation.

## Phase 6 - Reviewer pass (subagent)

Reviewer-subagent returns prioritized findings and questions.

HITL stop:

- Orchestrator summarizes reviewer findings by severity.
- Ask user which recommendations to apply now.
- If changes requested, return to implementation and then re-validate.

## Phase 7 - Final confirmation gate

Before PR creation/closure:

1. Summarize final implemented scope.
2. Summarize applied reviewer recommendations.
3. List deferred follow-ups.
4. Ask: "Do you confirm this feature is complete?"

Only after explicit confirmation continue.

## Phase 7.5 - Lessons learned (Engram)

Before PR draft, optionally record one high-signal lesson from this task:

- Include only mistakes, user-driven preference corrections, or process improvements.
- Use concise structure:
  - What happened
  - Impact
  - Prevention for next iteration
- Skip if there is no meaningful lesson.
- Hard cap: maximum 1 lesson per fully completed implementation.

## Phase 8 - PR Draft

PR description must include:

- Architecture phase and objective
- What changed
- Why this keeps boundaries clean
- Test evidence
- Follow-up tasks

PR must never be merged automatically.
