# Resolve Todo Parallel Workflow

> **Usage:** @-mention this workflow to resolve all pending CLI todos using parallel processing.

Resolve all TODO comments using parallel processing.

## Workflow

### 1. Analyze

Get all unresolved TODOs from the `.opencode/todos/*.md` directory

### 2. Plan

Create a markdown todo list of all unresolved items grouped by type. Make sure to look at dependencies that might occur and prioritize the ones needed by others. For example, if you need to change a name, you must wait to do the others. Output a mermaid flow diagram showing how we can do this. Can we do everything in parallel? Do we need to do one first that leads to others in parallel? Put the to-dos in the mermaid diagram flow-wise so the agent knows how to proceed in order.

### 3. Implement (PARALLEL)

Spawn a sub-agent for each unresolved item in parallel.

So if there are 3 comments, spawn 3 sub-agents in parallel like this:

1. Spawn a sub-agent to resolve comment1
2. Spawn a sub-agent to resolve comment2
3. Spawn a sub-agent to resolve comment3

Always run all sub-agents in parallel for each Todo item.

### 4. Commit & Resolve

- Commit changes
- Remove the TODO from the file, and mark it as resolved
- Push to remote
