# Resolve PR Parallel Workflow

> **Usage:** @-mention this workflow to resolve all PR comments using parallel processing.

Resolve all PR comments using parallel processing.

The agent automatically detects and understands your git context:

- Current branch detection
- Associated PR context
- All PR comments and review threads
- Can work with any PR by specifying the PR number, or ask it

## Workflow

### 1. Analyze

Get all unresolved comments for PR

```bash
gh pr status
gh pr view --comments
```

### 2. Plan

Create a markdown todo list of all unresolved items grouped by type.

### 3. Implement (PARALLEL)

Spawn a sub-agent for each unresolved item in parallel.

So if there are 3 comments, spawn 3 sub-agents in parallel like this:

1. Spawn a sub-agent to resolve comment1
2. Spawn a sub-agent to resolve comment2
3. Spawn a sub-agent to resolve comment3

Always run all sub-agents in parallel for each Todo item.

### 4. Commit & Resolve

- Commit changes
- Push to remote

Last, check `gh pr view --comments` again to see if all comments are resolved. If not, repeat the process from step 1.
