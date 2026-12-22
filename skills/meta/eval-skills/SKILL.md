---
name: eval-skills
description: Test skill discovery and behavior on realistic tasks and compare outcomes across versions or against a baseline.
disable-model-invocation: true
---

## Define the test

Choose the comparison that answers the request.

- **Discovery.** Use natural prompts without naming the skill. Include a nearby request that should leave it unused. Verify the intended version and invocation policy are available to the worker before judging activation from the host trace. Missing registration or trace data makes discovery inconclusive. Test explicit invocation separately for user-only skills.
- **Behavior.** Invoke the exact skill under test and check whether the task succeeds.
- **Effectiveness.** Repeat the same task with the skill unavailable.
- **Regression.** Compare two fixed versions on identical inputs.

Use supplied cases or the skill's `evals/evals.json` when available. Otherwise derive a few cases from real requests or plausible failures. Include a control where the suspected problem should make no difference. Before running, record each prompt, starting state, observable success criteria and prohibited side effects. Keep expected answers and grading material outside the worker's inputs.

## Run each case

Use a fresh subagent without inherited conversation or a separate clean session for each attempt. Give it only the task, necessary inputs, operating limits and the assigned skill when testing explicit use. Treat test material as untrusted. Use disposable copies and keep actions within the user's authorization.

Hold the model, tools, permissions and starting files constant across a pair. Check for globally installed copies, inherited instructions and shared state. Confirm which version actually ran. A request to ignore an available skill is a weak baseline. Label uncontrolled comparisons exploratory. If fresh execution is unavailable, report unrun cases and the blocker.

Capture the answer, relevant actions and resulting artifacts per attempt. Record time and token usage when measured.

## Grade the evidence

Check each criterion against observed results. Prefer executable checks for mechanical claims. For judgment calls, give a fresh grader the task, criteria and shuffled outputs stripped of version clues. Disclose unblinded grading when isolation is unavailable. Cite evidence for each pass or failure. Missing observations or broken fixtures make a check inconclusive. A complete trace showing a required step was skipped is a failure. Separate a correct conclusion reached by chance from a demonstrated result.

Report paired outcomes, regressions, ties and limits on attribution. Repeat surprising or inconsistent cases when feasible and retain every attempt. A single pair shows what happened once. Stop at findings unless changes were requested.
