# Agentic Dev Env Kit

General-purpose setup, workflow, and validation kit for an AI-assisted development environment on Windows. It is designed for mixed software projects such as web apps, backend services, desktop tools, automation scripts, data projects, AI/ML projects, and framework-specific codebases.

![Agentic development environment full flow](docs/assets/ai-coding-environment-flow.png)

## What This Repo Contains

- Repository-wide agent rules in [AGENTS.md](AGENTS.md).
- General coding, UI, and project rules in [docs](docs).
- Environment validation scripts in [scripts](scripts).
- A visual dashboard at [docs/ai-setup-dashboard.html](docs/ai-setup-dashboard.html).
- A reusable IDE setup prompt at [docs/ide-setup-prompt.md](docs/ide-setup-prompt.md).

## Tooling Model

| Category | Tools | Purpose |
| --- | --- | --- |
| IDE | Antigravity | Main development surface with agents, terminal, Git, and MCP integration. |
| AI agents | Codex CLI, Claude Code | Implementation, refactoring, debugging, review, and architecture support. |
| Search | Serena, ripgrep | Semantic code navigation first, fast text search second. |
| Documentation | Context7 | Current docs, APIs, framework references, and examples. |
| Context compression | Headroom | Compress tool output, logs, RAG chunks, and files before they reach the LLM. |
| Code structure | ast-grep | Structural search, pattern matching, and refactoring support. |
| Quality | Ruff, pylint, mypy | Linting, formatting, static analysis, and Python type checks. |
| Security | Semgrep | Static application security scanning. |
| Version control | Git | Branching, commits, history, collaboration, and remote sync. |

## Recommended Workflow

1. Understand the task and inspect the repo rules.
2. Search with Serena before opening files.
3. Use ripgrep or ast-grep when text or structural search is more precise.
4. Use Context7 for current framework, API, SDK, and CLI documentation.
5. Use Headroom where token-heavy logs, search output, RAG chunks, or long files need compression.
6. Make focused code changes.
7. Run quality checks with `ruff`, `pylint`, `mypy` when relevant, and `semgrep`.
8. Summarize changed files, validation, risks, and next steps.

## Quick Commands

```powershell
.\scripts\check-env.ps1
.\scripts\pre-push-check.ps1
```

```powershell
serena find_symbol <symbol>
rg <pattern>
ast-grep --pattern '<pattern>'
npm list -g headroom-ai --depth=0
ruff check .
mypy .
semgrep scan --config auto
git status
```

## Documentation

| File | Purpose |
| --- | --- |
| [docs/ai-workflow.md](docs/ai-workflow.md) | End-to-end development workflow and reusable prompts. |
| [docs/tool-cheatsheet.md](docs/tool-cheatsheet.md) | When to use Antigravity, Codex, Claude Code, and supporting tools. |
| [docs/coding-rules.md](docs/coding-rules.md) | General coding standards for mixed projects. |
| [docs/ui-rules.md](docs/ui-rules.md) | UI and frontend implementation standards. |
| [docs/project-rules.md](docs/project-rules.md) | General project and delivery rules. |
| [docs/setup-report.md](docs/setup-report.md) | Current setup status, installed tools, known issues, and validation results. |
| [docs/ide-setup-prompt.md](docs/ide-setup-prompt.md) | Copy-paste prompt for setting up an IDE-based AI development environment. |

## Validation Status

The current environment has been checked with:

- `scripts/check-env.ps1`
- `scripts/pre-push-check.ps1`

See [docs/setup-report.md](docs/setup-report.md) for the detailed report.
