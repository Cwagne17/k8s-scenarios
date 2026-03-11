# AI Scenario Generation Guide

Use this repository to generate certification practice scenarios from a requested domain such as `CKA Storage` or `CKA Troubleshooting`.

## Input Contract

When generating a scenario, the request should ideally specify:

- exam: `CKA`, `CKAD`, or `CKS`
- domain: blueprint domain or subtopic
- difficulty: `intro`, `intermediate`, or `exam-like`
- format: single scenario or grouped mini-course
- expected runtime: target completion time

If some fields are missing, default to:

- exam: `CKA`
- difficulty: `exam-like`
- format: `single scenario`
- expected runtime: `20 minutes`

## Generation Workflow

1. Map the domain to a blueprint section.
2. Choose one concrete operational objective.
3. Pick the minimal Killercoda environment.
4. Create scenario files from the template.
5. Write concise learner-facing instructions.
6. Add verification scripts for each step where practical.
7. Place the scenario in the appropriate course path.
8. Update the nearest `structure.json` if needed.

## Output Contract

A generated scenario should include:

- scenario title
- exam/domain metadata in the text or folder placement
- chosen Killercoda image
- intro and finish markdown
- at least one step with learner instructions
- verification logic when appropriate

## Prompt Template

Use a prompt like:

```text
Create a Killercoda-compatible CKA scenario for the domain <domain>.
Target difficulty: <difficulty>.
Target runtime: <runtime>.
Use the repository steering files and keep the scenario exam-realistic.
Choose the smallest suitable environment and create all needed files.
```

## Review Heuristics

Reject or revise AI-generated scenarios that:

- cover too many objectives at once
- depend on unstated prerequisites
- use the wrong Killercoda image size or topology
- verify by checking strings instead of cluster state
- read like a tutorial instead of an exam task
