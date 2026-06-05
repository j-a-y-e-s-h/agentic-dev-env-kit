# Coding Rules

## Defaults

- Prefer small, reviewable changes.
- Preserve the architecture and naming patterns already present in the repository.
- Favor explicit behavior over implicit framework magic.
- Use descriptive names for modules, services, components, functions, and data structures.
- Avoid adding dependencies unless they solve a real project problem.

## Python

- Follow `ruff` formatting and linting expectations.
- Keep functions short and single-purpose.
- Add comments only where the intent is not obvious.
- Prefer typed interfaces where the surrounding codebase already uses typing.
- Use `pylint` and `mypy` when the project has those quality gates configured.

## JavaScript and TypeScript

- Keep component state local and minimal.
- Prefer framework conventions over custom abstractions.
- Avoid unnecessary reactivity and avoid deeply nested state.
- Keep async error states explicit.

## Frameworks

- Check current framework docs with Context7 before changing unfamiliar APIs.
- Prefer extension points and configuration over modifying generated or vendor code.
- Keep project-specific rules in local docs when a framework needs special handling.

## Repository Hygiene

- Do not read secrets or private environment files.
- Keep generated artifacts out of source control unless they are intentional deliverables.
- Update docs when the workflow or tooling changes.
