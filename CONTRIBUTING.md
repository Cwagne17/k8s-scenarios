# Contributing

## Goal

Contributions should improve the quality, realism, and maintainability of Kubernetes certification practice scenarios.

## What To Contribute

- New exam-aligned scenarios
- Improvements to scenario verification
- Fixes for Kubernetes version compatibility
- Documentation that improves authoring consistency
- Course structure improvements for `CKA`, `CKAD`, `CKS`, and related tracks

## Authoring Expectations

- Keep scenarios Killercoda-compatible.
- Align changes to an exam blueprint whenever possible.
- Prefer focused scenarios over oversized labs.
- Use the smallest viable environment image.
- Avoid secrets, private credentials, or proprietary content.
- Keep instructions concise and operational.

## Scenario Checklist

Before opening a PR, verify:

- The scenario aligns to a concrete exam objective.
- The selected Killercoda image is justified by the task.
- Instructions are clear and minimal.
- Verification scripts check the intended outcome.
- File names and paths follow repository conventions.
- Any affected `structure.json` is updated.
- Documentation is updated when repository behavior changes.

## Naming Conventions

- Exam path: `courses/<exam>/...`
- Scenario slug: lowercase, hyphenated, concise
- Prefer numeric suffixes when related scenarios may expand over time

## Pull Requests

Include:

- the exam track
- the domain/objective covered
- the chosen environment image
- how the scenario was validated
- any assumptions about Kubernetes version behavior
