# AGENTS.md

## Purpose

This repository exists to build high-quality, Killercoda-compatible Kubernetes certification practice scenarios. AI agents working here should optimize for exam realism, scenario clarity, and repeatable structure.

## Primary Goal

Create and maintain scenario content for CNCF ecosystem certifications, starting with the Linux Foundation `CKA` exam.

## Current Priority

Prioritize `CKA` scenario and course development unless the user explicitly asks for `CKAD`, `CKS`, or another track.

## Sources of Truth

Before writing or modifying scenario content, read these files when relevant:

- `README.md`
- `docs/steering/exam-blueprints/cka.md`
- `docs/steering/scenario-design-principles.md`
- `docs/steering/ai-scenario-generation.md`
- `templates/killercoda/scenario.json`

## Operating Rules

- Keep scenarios compatible with Killercoda/Katacoda format.
- Default to the smallest viable Killercoda environment.
- Prefer `kubernetes-kubeadm-1node` unless the learning objective requires multiple nodes.
- Use `kubernetes-kubeadm-2nodes` for node scheduling, node troubleshooting, cross-node networking, or multi-node behavior.
- Design for the current Kubernetes image versions documented in the repo. Avoid version-specific behavior unless the scenario explicitly teaches it.
- Make each scenario solvable within `15-30` minutes unless the user requests a longer lab.
- Keep instructions concise. Test the learner on outcomes, not on reading long prose.
- Bias toward tasks a certification candidate would actually perform with `kubectl`, manifests, logs, events, RBAC inspection, networking, storage primitives, and cluster administration workflows.
- Avoid unrealistic “toy” tasks when a more exam-authentic task is available.
- Never include production secrets, tokens, or private credentials.

## Scenario Quality Bar

Every scenario should have:

- a clear exam/domain alignment
- a short operator-style objective
- a defined starting state
- one primary skill being tested and at most one secondary skill
- deterministic verification where feasible
- finish text summarizing what the learner should have demonstrated

## When Asked To Generate A Scenario From A Domain

Use this workflow:

1. Map the requested domain to a certification and blueprint section.
2. Choose `1-3` concrete hands-on objectives from that section.
3. Select the smallest suitable Killercoda environment.
4. Create a scenario folder with `scenario.json`, intro/finish content, step markdown, and verification scripts as needed.
5. Ensure the task measures practical execution, not trivia.
6. Document assumptions in the scenario text only if they matter to solving the task.

## Scenario Directory Convention

Use a path like:

- `courses/<exam>/<domain>/<scenario-slug>/`

Example:

- `courses/cka/services-networking/network-policy-deny-egress-01/`

## Recommended Scenario Slug Format

Use short, descriptive slugs ending in a sequence number when useful:

- `rbac-debug-01`
- `pv-pvc-reclaim-policy-01`
- `ingress-path-routing-02`

## Standard Scenario Files

Prefer this minimum structure:

- `scenario.json`
- `intro.md`
- `finish.md`
- `step1/text.md`
- `step1/verify.sh`

Add more step folders only when the scenario genuinely benefits from staged progression.

## Authoring Style

- Write instructions like an examiner or senior platform engineer.
- Tell the learner what outcome to achieve, not every command to type.
- Use copyable command blocks sparingly.
- Prefer verification scripts that check actual cluster state.
- Keep markdown clean and short.

## Course Structure

When adding scenarios under an exam track, update the closest `structure.json` if present.

## Non-Goals

- Do not turn the repository into a general Kubernetes tutorial dump.
- Do not add large vendor-specific tracks unless requested.
- Do not overfit scenarios to a single Kubernetes patch version.

## If Ambiguity Exists

Make the smallest reasonable assumption, proceed, and record the assumption in the relevant markdown or commit summary if it materially affects the scenario.
