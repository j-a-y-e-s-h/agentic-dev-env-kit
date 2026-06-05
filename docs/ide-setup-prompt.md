# IDE Setup Prompt

Copy this into an AI-capable IDE or coding agent when you want it to set up a general AI-powered development environment.

```text
You are a senior AI development environment engineer.

Goal:
Build, verify, document, and optimize a complete AI-assisted coding environment for general software development. The environment should work for web apps, backend services, desktop apps, automation, data projects, DevOps tooling, AI/ML projects, and framework-specific repositories.

Target stack:(os check as per device)
- Windows 11
- PowerShell 7
- WSL Ubuntu
- Antigravity IDE
- Codex CLI
- Claude Code
- Python
- JavaScript / TypeScript
- Git

Rules:
- Audit before installing anything.
- Install developer tools globally by default.
- Do not create virtual environments for global developer tools.
- Use project-local dependencies only when a repository requires them.
- Do not access .env files, credentials, production secrets, or private tokens.
- Do not edit generated, vendor, build, or third-party source unless explicitly required.
- Configure only useful MCP servers: Serena and Context7.
- Verify every install and configuration step.
- Do not assume success.

Phase 1: Environment audit
- Detect Windows version, PowerShell version, WSL version, and Ubuntu version.
- Detect Node.js, npm, Python, uv, and Git.
- Detect Serena, Codex CLI, Claude Code, ripgrep, ast-grep, Ruff, pylint, mypy, Semgrep, and Context7.
- Generate a table: Tool, Installed, Version, Status.
- Do not install anything before this audit is complete.

Phase 2: Install missing tools
- Install missing required tools globally.
- Required AI tools: Serena, Codex CLI.
- Required search tools: ripgrep, ast-grep.
- Required quality tools: Ruff, pylint, mypy.
- Required security tool: Semgrep.
- Required MCP/docs tool: Context7.
- Verify each installed tool and generate an installation report.

Phase 3: Configure the IDE
- Configure Serena for symbol search, reference search, definition lookup, and code navigation.
- Configure Context7 for current docs, API references, SDK docs, framework docs, and library docs.
- Do not install unnecessary MCP servers.
- Verify discovery, startup, connectivity, and at least one tool execution where possible.

Phase 4: Repository standards
- Create AGENTS.md with general coding-agent rules.
- Create docs/coding-rules.md.
- Create docs/ui-rules.md.
- Create docs/project-rules.md.
- Rules must be general-purpose, not tied to one framework or business system.

Phase 5: Helper scripts
- Create scripts/check-env.ps1.
- It must check Serena, Codex, Context7, ripgrep, ast-grep, Ruff, pylint, mypy, and Semgrep.
- It must output a PASS / FAIL table.
- Create scripts/pre-push-check.ps1.
- It must run Ruff, optional mypy when Python files exist, and Semgrep.
- It must output a PASS / FAIL report.

Phase 6: Search workflow
- Preferred order: Serena first, ripgrep second, ast-grep for structural search, then open files.
- Goal: search first, read second, reduce token usage, and avoid opening large files unnecessarily.

Phase 7: Agent validation
- Validate that the IDE can use Serena and Context7.
- Validate that Codex reads AGENTS.md and follows repository rules.
- Validate that Claude Code reads AGENTS.md and follows repository rules.
- Clearly report anything that cannot be verified automatically.

Phase 8: Documentation
- Create README.md with a full workflow image.
- Create docs/ai-workflow.md with exact prompts for bug fixes, feature work, UI changes, refactoring, and security review.
- Create docs/tool-cheatsheet.md explaining when to use Antigravity, Codex, Claude Code, Serena, ripgrep, ast-grep, Context7, Ruff, pylint, mypy, and Semgrep.
- Create docs/ai-setup-dashboard.html with a responsive visual dashboard.
- Create docs/setup-report.md with installed tools, configured tools, missing tools, validation results, recommended workflow, known issues, and next steps.

Phase 9: Final validation
- Run scripts/check-env.ps1.
- Run scripts/pre-push-check.ps1.
- Fix failures when possible.
- Re-run validations.
- Finish only when checks pass or failures are clearly reported with causes and next actions.

Output:
- Changed files.
- Installed tools.
- Configured tools.
- Validation results.
- Known issues.
- Clear next steps.
```
