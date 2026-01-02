# Compounding Engineering for Amp

> **Each unit of engineering work should make subsequent units of work easier—not harder.**

AI-powered development tools that get smarter with every use. This repository contains the Amp-compatible version of the Compounding Engineering plugin.

## Quick Start

```bash
# Source the shell aliases for easy access
source scripts/amp-aliases.sh

# Or use @-mentions directly in Amp
amp -x "Create a plan following @skills/workflows-plan for: add user auth"
```

---

## Directory Structure

```
compound-engineering-amp/
├── AGENTS.md                     # This file - main entry point
├── guidance/                     # Specialized reviewers and agents (27 files)
│   ├── review/                   # Code reviewers (14)
│   ├── research/                 # Research agents (4)
│   ├── design/                   # Design reviewers (3)
│   ├── workflow/                 # Workflow automation (5)
│   └── docs/                     # Documentation agents (1)
├── skills/                       # Amp skills (16 skills)
│   ├── workflows-plan/           # Create implementation plans
│   ├── workflows-review/         # Comprehensive code reviews
│   ├── workflows-work/           # Execute work plans
│   ├── compound-docs/            # Document solved problems
│   └── ...                       # 12 more specialized skills
├── workflows/                    # Workflow patterns (16 docs)
│   ├── deepen-plan.md           # Enhance plans with research
│   ├── plan-review.md           # Multi-perspective plan review
│   ├── triage.md                # Triage findings
│   ├── resolve-*.md             # Parallel resolution workflows
│   ├── playwright-test.md       # Browser testing
│   ├── xcode-test.md            # iOS simulator testing
│   ├── changelog.md             # Generate changelogs
│   └── ...                      # More utility workflows
├── scripts/
│   └── amp-aliases.sh           # Shell aliases for quick access
└── .amp/
    └── mcp.json                 # MCP server configuration
```

---

## Core Skills

Use these skills by referencing them with `@skills/skill-name`:

### @skills/workflows-plan
Create well-structured implementation plans from feature descriptions.

```
@skills/workflows-plan Add OAuth authentication with Google
```

**Features:**
- Multi-agent research (repo analysis, best practices, framework docs)
- Three detail levels (Minimal, More, A Lot)
- SpecFlow analysis for validation
- Output to `plans/` directory

### @skills/workflows-review
Perform exhaustive code reviews using multi-agent analysis.

```
@skills/workflows-review PR #123
@skills/workflows-review  # Current branch
```

**Features:**
- 15+ specialized review agents in parallel
- Security, performance, architecture analysis
- Stakeholder perspective analysis
- Todo generation for findings

### @skills/workflows-work
Execute work plans efficiently while maintaining quality.

```
@skills/workflows-work plans/add-oauth.md
```

**Features:**
- Quick start with clarification
- Test-as-you-go approach
- Quality checks with reviewer agents
- Git workflow with conventional commits

### @skills/compound-docs
Document solved problems to build searchable knowledge.

```
@skills/compound-docs  # After solving a problem
```

**Features:**
- Auto-detects solution confirmation
- YAML frontmatter with category validation
- Cross-references similar issues
- Searchable `docs/solutions/` structure

### Other Skills

| Skill | Description |
|-------|-------------|
| `agent-native-architecture` | Build AI agents using prompt-native architecture |
| `andrew-kane-gem-writer` | Write Ruby gems following Andrew Kane's patterns |
| `dhh-ruby-style` | Write Ruby/Rails in DHH's 37signals style |
| `dspy-ruby` | Build type-safe LLM applications with DSPy.rb |
| `every-style-editor` | Review copy for Every's style guide compliance |
| `file-todos` | File-based todo tracking system |
| `frontend-design` | Create production-grade frontend interfaces |
| `gemini-imagegen` | Generate images with Gemini API |
| `git-worktree` | Manage Git worktrees for parallel development |
| `skill-creator` | Guide for creating effective skills |
| `create-agent-skills` | Expert guidance for SKILL.md files |

---

## Workflows

Reference these workflow patterns with `@workflows/workflow-name` when needed:

### Planning & Review
| Workflow | Purpose |
|----------|---------|
| `@workflows/deepen-plan` | Enhance plans with parallel research agents |
| `@workflows/plan-review` | Get multi-perspective feedback on plans |

### Todo Management  
| Workflow | Purpose |
|----------|---------|
| `@workflows/triage` | Categorize and prioritize findings |
| `@workflows/resolve-parallel` | Resolve TODO comments in parallel |
| `@workflows/resolve-todo-parallel` | Resolve CLI todos in parallel |
| `@workflows/resolve-pr-parallel` | Resolve PR comments in parallel |

### Testing
| Workflow | Purpose |
|----------|---------|
| `@workflows/playwright-test` | Browser testing with Playwright |
| `@workflows/xcode-test` | iOS simulator testing |

### Utilities
| Workflow | Purpose |
|----------|---------|
| `@workflows/changelog` | Generate daily/weekly changelogs |
| `@workflows/report-bug` | Report plugin bugs |
| `@workflows/reproduce-bug` | Reproduce bugs from issues |
| `@workflows/create-agent-skill` | Create new skills |
| `@workflows/heal-skill` | Fix broken skills |
| `@workflows/release-docs` | Generate documentation |
| `@workflows/deploy-docs` | Validate for deployment |
| `@workflows/generate-command` | Create new workflow patterns |

---

## Guidance Files

Specialized reviewers and agents. Reference with `@guidance/...` when needed, or let globs auto-apply them to matching files.

### Code Review (14)
- `guidance/review/kieran-rails-reviewer.md` - Strict Rails conventions (auto-applies to `*.rb`, `*.erb`)
- `guidance/review/dhh-rails-reviewer.md` - DHH's 37signals style (auto-applies to `*.rb`)
- `guidance/review/security-sentinel.md` - Security audits
- `guidance/review/performance-oracle.md` - Performance analysis
- `guidance/review/code-simplicity-reviewer.md` - Simplification focus
- `guidance/review/architecture-strategist.md` - Architectural decisions
- `guidance/review/data-integrity-guardian.md` - Database migrations
- `guidance/review/pattern-recognition-specialist.md` - Code patterns
- And more in `guidance/review/`

### Research (4)
- `guidance/research/best-practices-researcher.md` - Industry best practices
- `guidance/research/framework-docs-researcher.md` - Framework documentation
- `guidance/research/repo-research-analyst.md` - Repository analysis
- `guidance/research/git-history-analyzer.md` - Git history analysis

### Design (3)
- `guidance/design/figma-design-sync.md` - Figma to code synchronization
- `guidance/design/design-implementation-reviewer.md` - Verify UI matches designs
- `guidance/design/design-iterator.md` - Iterative UI refinement

### Workflow (5)
- `guidance/workflow/pr-comment-resolver.md` - Resolve PR comments
- `guidance/workflow/lint.md` - Run linting checks
- `guidance/workflow/bug-reproduction-validator.md` - Reproduce bugs
- `guidance/workflow/spec-flow-analyzer.md` - Analyze user flows
- `guidance/workflow/every-style-editor.md` - Style guide editing

---

## Shell Aliases

For quick terminal access, source the aliases:

```bash
source scripts/amp-aliases.sh
```

Then use:
```bash
amp-plan "Add user authentication"    # Create plan
amp-review 123                         # Review PR #123
amp-work plans/feature.md             # Execute plan
amp-compound "Fixed the N+1"          # Document solution
amp-triage                            # Triage todos
amp-changelog                         # Generate changelog
amp-help                              # Show all aliases
```

---

## MCP Servers

Configure these MCP servers for enhanced capabilities:

```bash
amp mcp add playwright npx -y @playwright/mcp@latest --headless
amp mcp add context7 https://mcp.context7.com/mcp
```

Or use the bundled config in `.amp/mcp.json`.

---

## The Compounding Philosophy

This system creates a compounding knowledge loop:

```
Plan → Work → Review → Document → Improve → Plan...
  ↑                                           ↓
  └───────────────────────────────────────────┘
```

**Key Principles:**

1. **Document as you go** - Use @skills/compound-docs after solving non-trivial problems
2. **Learn from the past** - Solutions in `docs/solutions/` inform future work
3. **Parallelize where possible** - Use sub-agents for independent tasks
4. **Quality built in** - Test continuously, review before shipping
5. **Ship complete features** - Don't leave work 80% done

---

## Migrating from Claude Code

If you were using the Claude Code version:

| Claude Code | Amp |
|-------------|-----|
| `/workflows:plan` | `@skills/workflows-plan` or `amp-plan` |
| `/workflows:review` | `@skills/workflows-review` or `amp-review` |
| `/workflows:work` | `@skills/workflows-work` or `amp-work` |
| `/workflows:compound` | `@skills/compound-docs` or `amp-compound` |
| `/deepen-plan` | `@workflows/deepen-plan` or `amp-deepen` |
| `/triage` | `@workflows/triage` or `amp-triage` |
| `Task agent-name(...)` | "spawn a sub-agent to..." |
| `.claude/` | This repo root |
| Plugin install | Copy to project or `amp skill add` |

---

## Contributing

When adding new components:

1. **Skills** go in `skills/skill-name/SKILL.md`
2. **Workflows** go in `workflows/workflow-name.md`
3. **Guidance** goes in `guidance/category/name.md`
4. Update this AGENTS.md with new entries
5. Add shell alias if commonly used
