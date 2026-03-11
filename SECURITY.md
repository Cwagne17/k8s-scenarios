# Security Policy

## Reporting

If you discover a security issue in this repository, report it privately to the maintainers instead of opening a public issue.

## Scenario Safety Rules

Because this repository targets ephemeral Killercoda environments:

- Never commit production credentials, kubeconfigs, tokens, certificates, or secrets.
- Never use proprietary internal cluster data.
- Treat all scenario URLs and exposed HTTP services as public.
- Assume container images may be cached by public mirrors.

## Scope

This repository contains training content, not production services. Even so, contributors should treat the following as security-sensitive:

- embedded credentials of any kind
- scripts that download or expose secrets
- unsafe defaults that could train bad operational habits
