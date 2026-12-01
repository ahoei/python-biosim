# Project Name

> A minimal, language-agnostic project template for building, documenting, and maintaining software projects.

## Overview

This repository provides a reusable starting point for new projects.

It includes a lightweight development environment, documentation conventions, contribution guidelines, security guidance, and a standardised GitHub Actions CI/CD structure.

The template is intentionally technology-agnostic. Adapt it to your project's language, framework, tooling, and requirements while maintaining the core development and quality standards.

## What's included

| Component | Description |
|---|---|
| `.devcontainer/` | Development container configuration |
| `.env.example` | Example environment variable definitions |
| `docs/` | Additional project documentation |
| `pipeline-templates/` | Reusable GitHub Composite Actions for CI/CD pipelines |
| `.github/workflows/` | GitHub Actions workflow entry points and triggers |
| `AGENTS.md` | Instructions for AI coding agents |
| `CONTRIBUTING.md` | Contribution guidelines |
| `SECURITY.md` | Security policy |
| `Makefile` | Common project task entry point and pipeline abstraction layer |

## Getting started

1. Create a repository from this template.
2. Clone your new repository.
3. Replace template-specific names and descriptions.
4. Review the example environment configuration.
5. Adapt the development container to your requirements.
6. Implement the required Make targets for your project.
7. Review and adapt the GitHub Actions pipeline templates.
8. Configure required dependencies, secrets, permissions, and environments.
9. Update the documentation to reflect your project.

## Development

Use the provided development container where supported, or configure your preferred local development environment.

The `Makefile` acts as a central entry point for common development tasks and provides an abstraction layer between project-specific tooling and CI/CD orchestration.

Standard Make targets include:

| Target | Description |
|---|---|
| `make lint` | Run code quality and formatting checks |
| `make test` | Execute automated tests |
| `make security` | Run security and vulnerability checks |
| `make build` | Build or package the project |
| `make deploy-production` | Deploy the project to production |
| `make clean` | Remove generated files and artifacts |

These targets are provided as placeholders and must be implemented using the project's chosen language and tooling.

Additional targets may be introduced as required.

## Configuration

Copy `.env.example` to the appropriate local environment file and configure the required values.

- Never commit secrets, credentials, or private keys.
- Keep example configuration free of sensitive values.
- Document required configuration and defaults where appropriate.

## Documentation

- [Contributing](CONTRIBUTING.md)
- [Security](SECURITY.md)
- [Agent instructions](AGENTS.md)
- `docs/` for additional project documentation.

## CI/CD

This template provides a standardised, GitHub Actions-based CI/CD structure.

GitHub Actions handles pipeline orchestration, while reusable Composite Actions in `pipeline-templates/` contain the actual pipeline implementations. The `Makefile` provides an abstraction layer for project-specific commands.

### Pipeline architecture

| Location | Responsibility |
|---|---|
| `.github/workflows/` | Workflow entry points, triggers, permissions, and execution configuration |
| `pipeline-templates/` | Reusable pipeline implementations |
| `Makefile` | Project-specific pipeline commands |

Workflow entry points invoke the corresponding pipeline implementations from `pipeline-templates/`.

### Mandatory CI pipeline

The standard CI pipeline runs on pushes, pull requests, and manual execution.

It enforces the following validation stages:

1. **Lint** (`make lint`) – Code quality, formatting, and static analysis.
2. **Test** (`make test`) – Execute automated tests.
3. **Security** (`make security`) – Security checks and vulnerability scanning.
4. **Build** (`make build`) – Build or package the project.

All mandatory validation stages must succeed for CI to pass.

### Production deployment

Production deployment is handled by a separate workflow and must only be initiated through version tags.

The deployment workflow:

1. Is triggered when a version tag is pushed (e.g. `v1.0.0`).
2. Re-runs all mandatory validation stages.
3. Deploys to production only if all validation stages succeed.

Production deployment is executed through `make deploy-production`.

**Production deployments must never be part of the regular CI workflow or triggered by ordinary branch pushes or pull requests.**

Configure the GitHub `production` environment with the necessary secrets and protection rules. Consider requiring manual approval for production deployments and protecting release tags through repository rulesets.

### Customisation

The provided pipelines establish a standard baseline, but projects are expected to adapt them to their requirements.

- Implement all mandatory Make targets.
- Add language-specific GitHub Actions and dependencies where necessary.
- Extend or modify the Composite Actions in `pipeline-templates/` as required.
- Configure environment variables, secrets, permissions, and deployment protection rules.
- Introduce additional validation stages, workflows, or deployment environments where appropriate.

The intention is to maintain consistent quality and security standards across projects without enforcing a particular language, framework, or implementation.

## License

Add the applicable license and update this section before distributing the project.

---

**Template philosophy:** Keep things simple, explicit, maintainable, and adaptable. Establish consistent development and quality standards while leaving implementation choices to individual projects.