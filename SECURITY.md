# Security Policy

Security is an important part of maintaining this project.

This document describes basic security expectations and how to report potential vulnerabilities.

## Supported versions

Security fixes are generally applied to the actively maintained version.

If multiple versions are maintained, their support status should be documented here.

## Reporting a vulnerability

Please do not disclose unpatched vulnerabilities through public issues or discussions.

Use GitHub's private vulnerability reporting feature if it is enabled for this repository.

If private vulnerability reporting is unavailable, contact the repository maintainers through an appropriate private channel.

When reporting a vulnerability, include:

- A description of the issue.
- Potential impact and affected components.
- Steps to reproduce, where possible.
- Relevant logs or proof of concept, excluding sensitive information.
- Suggested mitigations, if known.

Please allow maintainers reasonable time to investigate and address the issue before public disclosure.

## Security expectations

Contributors and maintainers should:

- Never commit credentials, tokens, private keys, or other secrets.
- Keep dependencies and development tools reasonably up to date.
- Review third-party dependencies before introducing them.
- Validate untrusted input where applicable.
- Avoid exposing sensitive information in logs or error messages.
- Use secure defaults for configuration and deployment.
- Review CI/CD permissions and secrets carefully.

## Environment configuration

- Keep real environment files and credentials out of version control.
- Use `.env.example` for non-sensitive configuration examples.
- Avoid placing secrets in container definitions, pipeline files, or documentation.
- Use the relevant platform's secret management facilities.

## Scope

This policy applies to the repository, its maintained examples, configuration, and associated development workflows.

Example configurations and pipeline templates should be reviewed and adapted before being used in production environments.

---

Thank you for helping keep the project and its users secure.