# AI Tool Cheatsheet

## When To Use Antigravity

Best for:

- UI work
- Exploration
- Understanding code
- Multi-file navigation
- IDE-driven planning and execution

Use it when you need broad visual context and quick movement across related files.

## When To Use Codex

Best for:

- Backend changes
- Full-stack implementation
- Refactoring
- Debugging
- Performance optimization

Use it when the task is implementation-heavy and you want direct edits in the repo.

## When To Use Claude Code

Best for:

- Architecture review
- Security review
- Second opinion
- Design discussions

Use it when you want a critical read on structure, risks, or tradeoffs.

## Supporting Tools

| Tool | Use For |
| --- | --- |
| Serena | Semantic symbol search, references, definitions, and navigation. |
| ripgrep | Fast text search across the repository. |
| ast-grep | Structural code search and pattern-based refactoring. |
| Context7 | Current framework docs, API references, SDK examples, and CLI usage. |
| Headroom | Compress token-heavy tool output, logs, RAG chunks, files, and shared agent context. |
| Ruff | Python linting, formatting, and import quality. |
| pylint | Deeper Python static analysis when configured. |
| mypy | Python type checking when configured. |
| Semgrep | Security and code-pattern scanning. |

## Copy-Paste Prompts

### Antigravity

```text
Use Serena first to map the relevant code paths, use Headroom for large context compression when output gets noisy, then use Context7 for current framework or API details. Keep the plan scoped, make the code changes in the existing project style, run the relevant checks, and report changed files plus validation results.
```

### Codex

```text
Make the requested code change in this repository, keep the scope tight, run the repo checks, and tell me exactly which files changed and what still needs validation.
```

### Claude Code

```text
Review this implementation for architecture, security, and maintainability risks. Call out the highest-impact issues first and separate real defects from style preferences.
```
