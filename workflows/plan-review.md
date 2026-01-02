# Plan Review Workflow

**Invoke this workflow by @-mentioning `@workflows/plan-review.md` in your message.**

This workflow orchestrates multiple specialized reviewers to evaluate implementation plans in parallel, providing diverse perspectives on code quality, architecture, and simplicity.

## Purpose

Before implementing a plan, have it reviewed by multiple expert perspectives to catch issues early:

- **Rails philosophy violations** (DHH reviewer)
- **Code quality and convention gaps** (Kieran reviewer)  
- **Unnecessary complexity** (Simplicity reviewer)

## Reviewers

This workflow uses three specialized review agents in parallel:

### 1. DHH Rails Reviewer
**Guidance:** `@guidance/review/dhh-rails-reviewer.md`

Channels David Heinemeier Hansson's philosophy:
- Rails convention adherence (fat models, skinny controllers, RESTful routes)
- JavaScript framework pattern contamination detection
- Unnecessary abstraction identification
- Champions the majestic monolith and vanilla Rails with Hotwire

### 2. Kieran Rails Reviewer
**Guidance:** `@guidance/review/kieran-rails-reviewer.md`

Super senior Rails developer with high quality bar:
- Strict on existing code modifications
- Pragmatic on new isolated code
- Turbo streams convention enforcement
- Testability and clarity focus
- "Duplication > Complexity" philosophy

### 3. Code Simplicity Reviewer
**Guidance:** `@guidance/review/code-simplicity-reviewer.md`

YAGNI and minimalism specialist:
- Questions necessity of every line
- Challenges premature abstractions
- Identifies over-engineering
- Estimates potential LOC reduction

## How to Use

### Basic Usage

```
@workflows/plan-review.md

Review this implementation plan:
[paste plan content or reference plan file]
```

### With a Plan File

```
@workflows/plan-review.md

Review the plan at plans/feature-implementation.md
```

## Parallel Review Process

When invoked, run all three reviewers in parallel:

1. **Spawn three parallel review passes** - each reviewer analyzes the same plan independently
2. **Collect all feedback** - gather issues, recommendations, and concerns from each perspective
3. **Synthesize results** - combine into actionable feedback organized by severity

## Expected Output

After parallel review, provide a consolidated summary:

```markdown
## Plan Review Summary

### Critical Issues (must fix before implementation)
- [Issue from any reviewer that blocks implementation]

### Rails Philosophy Concerns (DHH)
- [Convention violations, pattern contamination, complexity issues]

### Code Quality Gaps (Kieran)
- [Testing concerns, naming issues, convention violations]

### Simplification Opportunities (Simplicity)
- [YAGNI violations, unnecessary abstractions, LOC reduction estimates]

### Recommendations
1. [Prioritized list of changes to make to the plan]

### Verdict
[APPROVED / NEEDS REVISION / MAJOR REWORK REQUIRED]
```

## When to Use This Workflow

- Before implementing significant features
- When planning architectural changes
- After creating implementation plans with `/plan`
- When uncertain about approach complexity
- For Rails/Ruby projects requiring convention adherence

## Related Workflows

- Code review (post-implementation review)
- Implementation planning
