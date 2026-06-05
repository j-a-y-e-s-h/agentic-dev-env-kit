# Agent Rules

## Scope

- Target: general software development across web, backend, desktop, automation, data, AI/ML, and framework-specific projects.
- Follow the current repository structure and project conventions before introducing new patterns.
- Keep changes focused on the requested task and avoid unrelated rewrites.

## Search Order

- Search before reading files.
- Use Serena first.
- Use ripgrep second.
- Open a file only after search narrows the target.

## Safety

- Never access `.env`.
- Never access credentials.
- Never access production secrets.
- Avoid broad file reads when a targeted search is enough.

## Quality Gates

- Run `ruff check .` before completion.
- Run `pylint` when Python code changes and a pylint configuration exists.
- Run `mypy` when Python type checking is configured or the change touches typed Python code.
- Run `semgrep scan --config auto` before push.
- Run the project test command when tests exist.

## Handoff Requirements

- List changed files.
- State what was validated.
- Include testing steps.
- Call out anything that could not be verified.
