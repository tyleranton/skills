---
name: resolve-design
description: Turn an idea or plan into prioritized design proposals with selectable alternatives and trade-offs for review.
disable-model-invocation: true
---

Resolve the design in one pass. Let the user skim the recommendations and reply only with exceptions.

## Work through the design tree

1. Identify the goal, constraints and existing decisions. Ask for the subject only if it's missing entirely. Check relevant code, tests and project guidance yourself. Follow the closest working precedent unless a concrete requirement justifies departing from it. Stop investigating when further reading is unlikely to change a proposal or its risks.
2. Start with the choices that constrain others. Compare viable options against the same criteria, recommend one and follow its consequences without pausing for approval. Track which proposals would change if each choice were reversed.
3. Where evidence runs out, state a working assumption and what changes if it is wrong. If no responsible default exists, flag the dependency and offer conditional paths without preselecting one. Finish independent branches.
4. Stress-test the combined design against the goal, failure cases and conflicting constraints. Revise upstream choices and revisit their dependents until the recommendations fit together. Fold minor details into their parent.

## Present one review

Lead with the proposed direction in one sentence. Put prerequisites first. Among independent choices, lead with the one whose reversal would change the most. Give each proposal a stable number and each option a stable letter, including the recommendation.

- Keep the recommended code and action, material risks, consequential assumptions and affected proposal numbers visible. Distinguish a recommendation from an accepted decision.
- Under each proposal, use a specific comparison title like “Why SQLite over JSON?” Start collapsed. Give each realistic option a benefit and cost. Explain what tips the choice over its strongest rival and what would reverse it. Skip invented alternatives for fixed constraints.
- When the host supports embedded interactive reviews, follow its rendering guidance (such as the visualize skill). Adapt a copy of [review.html](review.html) using the current proposals. Replace the sample heading, root ID in markup and script, and rows. Use a null pick for unresolved choices and set accepted to true for settled picks. Keep IDs stable across revisions. Treat project text as data, escaping any literal less-than signs in script data as `\u003c`. Verify the controls. Present the proposals once.
- Otherwise, when local files are usable, link a standalone copy with UTF-8 and viewport metadata. Include the short recommendations in chat. For text-only delivery, put the comparisons in a numbered Alternatives section after the recommendations. Keep raw HTML out of chat.
- Show only changes from the proposed defaults in the copyable reply. Selections are a draft until the user replies. Mention once that they can reply with exceptions like `2C, 3B`, use their own words or accept the design. Stop at the proposal. Implementation requires explicit authorization.

## Revise by exception

Start with one line summarizing how you interpreted feedback and which proposals remain open. Accept terse codes case-insensitively. Apply overrides together. Treat explicit selections as decisions and leave untouched proposals in place. Silence does not imply acceptance. A blanket acceptance covers the reviewed design, excluding unresolved conditions and any new consequences.

Revisit dependent branches and flag conflicting overrides. Report only changed, new or retired proposals and their consequences. Preserve numbers and letters even when the recommendation changes. Never recycle retired identifiers. In a revised review, use the current picks as defaults so prior choices need no resubmission.
