# Compound Engineering for Amp

AI-powered development tools that get smarter with every use. Make each unit of engineering work easier than the last.

> Ported from the [Claude Code plugin](https://github.com/EveryInc/compound-engineering-plugin) for use with [Amp](https://ampcode.com).

## Components

| Component      | Count | Description                                       |
| -------------- | ----- | ------------------------------------------------- |
| Skills         | 16    | Installable capabilities with SKILL.md format     |
| Guidance Files | 27    | Specialized reviewer personas and research agents |
| Workflows      | 16    | Multi-step workflow documentation                 |
| MCP Servers    | 2     | Playwright browser automation, Context7 docs      |

---

## Installation

### Global Installation (All Projects)

Use this approach to make compound engineering available in every project you work on.

#### 1. Clone to a permanent location

```bash
git clone https://github.com/nbbaier/compound-engineering-amp ~/compound-engineering-amp
```

#### 2. Install skills globally

```bash
amp skill add ~/compound-engineering-amp
```

This installs all 16 skills and makes them available in any project via `@skills/skill-name`.

#### 3. Create global AGENTS.md

Add a reference to the main AGENTS.md in your global config:

```bash
mkdir -p ~/.config/amp
echo 'See @~/compound-engineering-amp/AGENTS.md' >> ~/.config/amp/AGENTS.md
```

This loads the methodology documentation into every Amp session.

#### 4. Configure MCP servers (global)

```bash
amp mcp add playwright npx -y @playwright/mcp@latest --headless
amp mcp add context7 https://mcp.context7.com/mcp
```

#### 5. Set up shell aliases

```bash
echo 'source ~/compound-engineering-amp/scripts/amp-aliases.sh' >> ~/.zshrc
source ~/.zshrc
```

---

### Per-Project Installation

Use this approach for project-specific customization or when you want to version the methodology with your project.

#### 1. Copy to your project

```bash
git clone https://github.com/nbbaier/compound-engineering-amp
cp -r compound-engineering-amp/{AGENTS.md,guidance,workflows,skills,scripts,.amp} ./your-project/
```

Or add as a git submodule:

```bash
git submodule add https://github.com/nbbaier/compound-engineering-amp .compound
```

#### 2. Install skills from local path

```bash
amp skill add ./skills/workflows-plan
amp skill add ./skills/workflows-review
amp skill add ./skills/workflows-work
amp skill add ./skills/compound-docs
```

#### 3. Configure MCP servers

```bash
amp mcp add playwright npx -y @playwright/mcp@latest --headless
amp mcp add context7 https://mcp.context7.com/mcp
```

The AGENTS.md file will be automatically loaded by Amp when you're in the project directory.

---

## How to Use

### Understanding the Components

| Component | What it is | How it loads | How to invoke |
|-----------|-----------|--------------|---------------|
| **Skills** | Complex workflows with instructions | Installed via `amp skill add` | `@skills/skill-name` in your message |
| **Workflows** | Step-by-step process guides | On-demand when @-mentioned | `@workflows/workflow-name.md` |
| **Guidance** | Specialized reviewer personas | Auto-loads via `globs:` OR on-demand | `@guidance/category/name.md` |

---

### Invoking Skills

Skills are the primary way to use compound engineering. They're installed globally and available in any project.

#### Core Workflow Skills

**Create a Plan** - Transform feature ideas into structured implementation plans:
```bash
# Using shell alias
amp-plan "Add OAuth authentication with Google"

# Using @-mention in Amp
amp -x "Create a plan following @skills/workflows-plan for: add user authentication"

# Interactive - just mention the skill
"I want to add a new feature. Use @skills/workflows-plan to help me plan it."
```

**Review Code** - Comprehensive multi-agent code review:
```bash
# Review a specific PR
amp-review 123

# Review current branch
amp -x "Review the current branch using @skills/workflows-review"

# In a conversation
"Please review my changes using @skills/workflows-review"
```

**Execute Work** - Follow a plan systematically:
```bash
# Execute a plan file
amp-work plans/add-oauth.md

# Using @-mention
amp -x "Execute @skills/workflows-work on plans/feature.md"
```

**Document Solutions** - Capture solved problems for future reference:
```bash
# After solving a problem
amp-compound "Fixed the N+1 query issue"

# In conversation
"We just fixed that bug. Use @skills/compound-docs to document it."
```

#### Other Skills

```bash
# Ruby/Rails development
"Write this gem following @skills/andrew-kane-gem-writer patterns"
"Refactor this controller using @skills/dhh-rails-style"

# Frontend
"Build this dashboard using @skills/frontend-design"

# AI/LLM development
"Create an agent using @skills/agent-native-architecture"
"Build this feature with @skills/dspy-ruby"

# Image generation
"Generate a logo using @skills/gemini-imagegen"

# Git workflows
"Set up a worktree using @skills/git-worktree"
```

---

### Invoking Workflows

Workflows are step-by-step guides for specific processes. Reference them when you need to follow a particular methodology.

```bash
# Enhance a plan with research
"Improve this plan using @workflows/deepen-plan.md"

# Get multi-perspective feedback
"Review this plan following @workflows/plan-review.md"

# Triage and prioritize issues
amp-triage
# or
"Triage these findings using @workflows/triage.md"

# Resolve TODOs in parallel
"Fix all TODO comments following @workflows/resolve-parallel.md"

# Browser testing
"Test this page using @workflows/playwright-test.md"

# Generate a changelog
amp-changelog
# or
"Create a changelog following @workflows/changelog.md"
```

---

### Invoking Guidance Files

Guidance files are specialized reviewer personas. They load automatically for matching file types (via `globs:`) or can be explicitly referenced.

#### Auto-Loading via Globs

Some guidance files have `globs:` frontmatter that auto-applies them when you work on matching files:

| Guidance File | Auto-applies to |
|---------------|-----------------|
| `kieran-rails-reviewer.md` | `*.rb`, `*.erb` |
| `dhh-rails-reviewer.md` | `*.rb` |

When you edit a `.rb` file, these reviewers' guidance automatically loads.

#### Explicit Invocation

For guidance without globs, or when you want a specific perspective:

```bash
# Security review
"Review this code from a security perspective using @guidance/review/security-sentinel.md"

# Performance analysis
"Analyze the performance of this query using @guidance/review/performance-oracle.md"

# Architecture review
"Evaluate this design using @guidance/review/architecture-strategist.md"

# Research
"Research best practices for this using @guidance/research/best-practices-researcher.md"
"Look up the framework docs using @guidance/research/framework-docs-researcher.md"

# Design review
"Check if this matches the Figma using @guidance/design/figma-design-sync.md"
```

#### Multi-Agent Review

Combine multiple guidance files for comprehensive review:

```bash
"Review this PR using:
- @guidance/review/security-sentinel.md
- @guidance/review/performance-oracle.md  
- @guidance/review/kieran-rails-reviewer.md"
```

---

### Shell Aliases Quick Reference

After sourcing `amp-aliases.sh`:

| Alias | Command | Description |
|-------|---------|-------------|
| `amp-plan "desc"` | Create plan | Transform feature description into implementation plan |
| `amp-review [PR#]` | Review code | Run multi-agent code review |
| `amp-work <file>` | Execute plan | Follow a plan file systematically |
| `amp-compound "desc"` | Document | Capture solved problem as documentation |
| `amp-triage` | Triage | Categorize and prioritize findings |
| `amp-changelog` | Changelog | Generate changelog from recent commits |
| `amp-deepen` | Enhance plan | Add research to each plan section |
| `amp-help` | Help | Show all available aliases |

---

## Complete Workflow Example

Here's how the pieces fit together for a typical feature:

```bash
# 1. Plan the feature
amp-plan "Add user profile photo uploads with S3 storage"
# Creates plans/add-user-photo-uploads.md

# 2. Enhance the plan with research
amp -x "Enhance plans/add-user-photo-uploads.md following @workflows/deepen-plan.md"

# 3. Execute the work
amp-work plans/add-user-photo-uploads.md

# 4. Review your changes
amp-review

# 5. Triage any findings
amp-triage

# 6. Document what you learned
amp-compound "Implemented S3 direct uploads with presigned URLs"

# 7. Generate changelog
amp-changelog
```

---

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
├── skills/                # Amp-compatible skills (16)
│   ├── workflows-plan/
│   ├── workflows-review/
│   ├── workflows-work/
│   ├── compound-docs/
│   └── ...
├── scripts/
│   └── amp-aliases.sh     # Shell aliases
└── .amp/
    └── mcp.json           # MCP server configuration
```

---

## Migrating from Claude Code Plugin

| Claude Code | Amp Equivalent |
|-------------|----------------|
| `/workflows:plan` | `@skills/workflows-plan` or `amp-plan` |
| `/workflows:review` | `@skills/workflows-review` or `amp-review` |
| `/workflows:work` | `@skills/workflows-work` or `amp-work` |
| `/workflows:compound` | `@skills/compound-docs` or `amp-compound` |
| `/deepen-plan` | `@workflows/deepen-plan.md` or `amp-deepen` |
| `/triage` | `@workflows/triage.md` or `amp-triage` |
| `/changelog` | `@workflows/changelog.md` or `amp-changelog` |
| `Task agent-name(...)` | "spawn a sub-agent to..." |
| `@agent-kieran-rails-reviewer` | `@guidance/review/kieran-rails-reviewer.md` |
| `.claude/` directory | This repo root |
| Plugin marketplace install | `amp skill add` |

---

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

---

## License

MIT
