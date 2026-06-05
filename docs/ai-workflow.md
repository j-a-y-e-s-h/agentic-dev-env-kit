# AI Development Workflow

## Visual Flow

![Agentic development environment full flow](assets/ai-coding-environment-flow.png)

```mermaid
flowchart TD
    Task --> Understand[Understand]
    Understand --> Search[Serena / ripgrep / ast-grep]
    Search --> Docs[Context7 Docs]
    Docs --> Headroom[Headroom Context Compression]
    Headroom --> Code[Plan and Code]
    Code --> Quality[Ruff / pylint / mypy]
    Quality --> Security[Semgrep]
    Security --> Verify[Test and Verify]
    Verify --> Commit[Commit and Sync]
```

## Recommended Sequence

1. Understand the task and inspect repository rules.
2. Search with Serena before opening files.
3. Use ripgrep for fast text search and ast-grep for structural search.
4. Confirm API, framework, SDK, or CLI details with Context7.
5. Use Headroom for token-heavy logs, search results, RAG chunks, files, and cross-agent context.
6. Make the smallest practical code change.
7. Run relevant checks: `ruff`, `pylint`, `mypy`, tests, and `semgrep`.
8. Commit only after the checks pass or failures are clearly documented.

## Copy-Paste Prompts

### Bug Fix

```text
Use Serena first to find the failing code path, then use ripgrep or ast-grep only where they are more precise. Use Headroom when logs or search output are too large for direct review. Confirm any current framework or API behavior with Context7, implement the smallest fix, run the relevant checks, and report changed files plus test steps.
```

### Feature or Module Creation

```text
Use Serena to inspect the current project structure and naming conventions. Use Context7 to confirm current framework patterns and Headroom for large context compression when needed. Create the feature or module in the existing style, include the files created, and finish with quality and security validation.
```

### UI Changes

```text
Use Serena to locate the relevant components, routes, views, styles, and tests. Use Context7 for current UI framework details and Headroom if generated output or screenshots create large context. Keep the interface responsive and accessible, and validate with the repo's lint, test, and security checks.
```

### Refactoring

```text
Map the code paths with Serena, verify any current library syntax with Context7, then refactor for readability and lower coupling without changing behavior. Summarize the before and after shape and run Ruff and Semgrep.
```

### Security Review

```text
Use Serena to find the sensitive paths, use Context7 only for current security-related framework behavior, then inspect for secrets, privilege escalation, and unsafe data handling. Report concrete risks, not generic advice.
```
