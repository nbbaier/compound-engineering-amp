# Compound Engineering for Amp

AI-powered development tools that get smarter with every use. Make each unit of engineering work easier than the last.

> Ported from the [Claude Code plugin](https://github.com/EveryInc/compound-engineering-plugin) for use with [Amp](https://ampcode.com).

## Components

| Component | Count | Description |
|-----------|-------|-------------|
| Skills | 16 | Installable capabilities with SKILL.md format |
| Guidance Files | 27 | Specialized reviewer personas and research agents |
| Workflows | 16 | Multi-step workflow documentation |
| MCP Servers | 2 | Playwright browser automation, Context7 docs |

## Installation

### 1. Clone or copy to your project

```bash
# Clone the repo
git clone https://github.com/YOUR_ORG/compound-engineering-amp.git

# Or copy to your project root
cp -r compound-engineering-amp/{AGENTS.md,guidance,workflows,skills,scripts} ./
```

### 2. Install skills

```bash
# Install individual skills
amp skill add ./skills/compound-docs
amp skill add ./skills/workflows-plan
amp skill add ./skills/workflows-review
amp skill add ./skills/workflows-work

# Or install from remote once published
amp skill add YOUR_ORG/compound-engineering-amp/skills/compound-docs
```

### 3. Configure MCP servers

```bash
amp mcp add playwright npx -y @playwright/mcp@latest --headless
amp mcp add context7 https://mcp.context7.com/mcp
```

### 4. Set up shell aliases (optional)

```bash
# Add to ~/.bashrc or ~/.zshrc
source /path/to/compound-engineering-amp/scripts/amp-aliases.sh
```

## Structure

```
compound-engineering-amp/
├── AGENTS.md              # Main entry point (auto-loaded by Amp)
├── guidance/              # Reviewer personas and agents (27)
│   ├── review/            # Code reviewers (14)
│   ├── research/          # Research agents (4)
│   ├── design/            # Design reviewers (3)
│   ├── workflow/          # Workflow automation (5)
│   └── docs/              # Documentation agents (1)
├── workflows/             # Multi-step workflow guides (16)
│   ├── deepen-plan.md
│   ├── plan-review.md
│   ├── triage.md
│   ├── resolve-*.md
│   ├── playwright-test.md
│   ├── xcode-test.md
│   └── ...
├── skills/                # Amp-compatible skills (16)
│   ├── workflows-plan/    # Create implementation plans
│   ├── workflows-review/  # Comprehensive code reviews
│   ├── workflows-work/    # Execute work plans
│   ├── compound-docs/     # Document solved problems
│   └── ...                # 12 more specialized skills
├── scripts/
│   └── amp-aliases.sh     # Shell aliases for quick access
└── .amp/
    └── mcp.json           # MCP server configuration
```

## Quick Start

### Using Shell Aliases

```bash
source scripts/amp-aliases.sh

amp-plan "Add user authentication"    # Create plan
amp-review 123                         # Review PR #123
amp-work plans/feature.md             # Execute plan
amp-compound "Fixed the N+1"          # Document solution
amp-triage                            # Triage todos
amp-help                              # Show all aliases
```

### Using @-mentions

```bash
# Reference skills
amp -x "Create a plan following @skills/workflows-plan for: add OAuth"

# Reference workflows
amp -x "Triage pending todos following @workflows/triage"

# Reference guidance
amp -x "Review this code following @guidance/review/kieran-rails-reviewer.md"
```

## Skills

### Core Workflow Skills

| Skill | Description |
|-------|-------------|
| `workflows-plan` | Create well-structured implementation plans |
| `workflows-review` | Comprehensive multi-agent code reviews |
| `workflows-work` | Execute work plans efficiently |
| `compound-docs` | Document solved problems for future reference |

### Specialized Skills

| Skill | Description |
|-------|-------------|
| `agent-native-architecture` | Build AI agents using prompt-native architecture |
| `andrew-kane-gem-writer` | Write Ruby gems following Andrew Kane's patterns |
| `create-agent-skills` | Expert guidance for creating SKILL.md files |
| `dhh-rails-style` | Write Rails code in DHH's 37signals style |
| `dhh-ruby-style` | Write Ruby code in DHH's style |
| `dspy-ruby` | Build type-safe LLM applications with DSPy.rb |
| `every-style-editor` | Review copy for Every's style guide compliance |
| `file-todos` | File-based todo tracking system |
| `frontend-design` | Create production-grade frontend interfaces |
| `gemini-imagegen` | Generate images with Gemini API |
| `git-worktree` | Manage Git worktrees for parallel development |
| `skill-creator` | Guide for creating effective skills |

## Guidance Files

### Code Review (14)
- `kieran-rails-reviewer` - Strict Rails conventions
- `dhh-rails-reviewer` - DHH's 37signals style
- `security-sentinel` - Security audits
- `performance-oracle` - Performance analysis
- `code-simplicity-reviewer` - Simplification focus
- `architecture-strategist` - Architectural decisions
- `data-integrity-guardian` - Database migrations
- And 7 more...

### Research (4)
- `best-practices-researcher` - Industry best practices
- `framework-docs-researcher` - Framework documentation
- `repo-research-analyst` - Repository analysis
- `git-history-analyzer` - Git history analysis

### Design (3)
- `figma-design-sync` - Figma to code synchronization
- `design-implementation-reviewer` - Verify UI matches designs
- `design-iterator` - Iterative UI refinement

### Workflow (5)
- `pr-comment-resolver` - Resolve PR comments
- `lint` - Run linting checks
- `bug-reproduction-validator` - Reproduce bugs
- `spec-flow-analyzer` - Analyze user flows
- `every-style-editor` - Style guide editing

## Workflows

| Workflow | Description |
|----------|-------------|
| `deepen-plan` | Enhance plans with parallel research agents |
| `plan-review` | Multi-perspective plan review |
| `triage` | Categorize and prioritize findings |
| `resolve-parallel` | Resolve TODO comments in parallel |
| `resolve-todo-parallel` | Resolve CLI todos in parallel |
| `resolve-pr-parallel` | Resolve PR comments in parallel |
| `playwright-test` | Browser testing with Playwright |
| `xcode-test` | iOS simulator testing |
| `changelog` | Generate daily/weekly changelogs |
| `report-bug` | Report plugin bugs |
| `reproduce-bug` | Reproduce bugs from issues |
| `create-agent-skill` | Create new skills |
| `heal-skill` | Fix broken skills |
| `release-docs` | Generate documentation |
| `deploy-docs` | Validate for deployment |
| `generate-command` | Create new workflow patterns |

## Differences from Claude Code Plugin

| Claude Code | Amp | Notes |
|-------------|-----|-------|
| `/workflows:plan` | `@skills/workflows-plan` or `amp-plan` | Skill-based invocation |
| `/workflows:review` | `@skills/workflows-review` or `amp-review` | Skill-based invocation |
| `/workflows:work` | `@skills/workflows-work` or `amp-work` | Skill-based invocation |
| `/workflows:compound` | `@skills/compound-docs` or `amp-compound` | Skill-based invocation |
| `/deepen-plan` | `@workflows/deepen-plan` | Workflow doc reference |
| `/triage` | `@workflows/triage` or `amp-triage` | Workflow doc reference |
| `Task agent-name(...)` | "spawn a sub-agent to..." | Natural language |
| Plugin marketplace | Copy to project or `amp skill add` | Direct installation |

## Philosophy

**Compounding Engineering:** Each unit of engineering work should make subsequent units of work easier—not harder.

```
Plan → Work → Review → Document → Improve → Plan...
  ↑                                           ↓
  └───────────────────────────────────────────┘
```

**Key Principles:**
1. **Document as you go** - Use compound-docs after solving non-trivial problems
2. **Learn from the past** - Solutions in `docs/solutions/` inform future work
3. **Parallelize where possible** - Use sub-agents for independent tasks
4. **Quality built in** - Test continuously, review before shipping
5. **Ship complete features** - Don't leave work 80% done

## License

MIT
