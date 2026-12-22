---
name: setup-verification
description: Create or refine a project-local skill for verifying application behavior.
disable-model-invocation: true
---

## Discover

Identify the target and inspect project guidance, skills, tools, tests and fixtures. If the user named only the application, choose a representative behavior. Trace the user action through any test helpers to the assertions. Which steps do they bypass? Could the test pass with a broken control or stale data?

If a fresh agent can already exercise the action and verify the visible result and relevant side effects from that guidance, point to the instructions and checks and stop. Otherwise name the gap and focus on it.

## Exercise

Define what would confirm the behavior. Use the project's tools and isolated test data. Before driving a running application, use a read-only check to confirm the instance belongs to this run, serves the intended build and is ready.

Exercise the real interface end to end. In a UI, activate the actual control. Where practical, try a case that should fail the same check.

Capture the action and visible outcome at each decisive step with screenshots or a transcript. Independently verify any persisted change or other side effect. Save that result alongside the visible evidence and show how both refer to the same action or item.

Keep evidence separate from scratch state. Clean up only what you created, including after failures. If you can't demonstrate the behavior, stop and report the blocker.

## Write

Update the matching skill or create `.agents/skills/verify-<target>/SKILL.md` following project conventions. Make it discoverable with a description that names the target and says when to use it.

Show how to choose a check for the change. Include a working example with prerequisites, exact setup, instance checks, actions, expected observations, evidence locations and cleanup. Explain what could produce a misleading pass and how to rule it out.

Keep project-specific knowledge a fresh agent would otherwise need to rediscover. Link to maintained instructions. Reuse automation through supported commands or imports. Avoid extracting or rewriting test source by matching its text. Add a helper only when it materially improves repeatability. Include a feature map only when distinct user paths need separate instructions.

## Validate

Repeat the example from a fresh starting state using only the skill and its references. Confirm the evidence survives cleanup. Document any recovery steps, fix gaps and rerun. Report the skill path, evidence paths and remaining limits.
