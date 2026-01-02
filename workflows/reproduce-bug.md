# Reproduce Bug Workflow

> **Usage:** @-mention this workflow with a GitHub issue number to reproduce and investigate a bug using logs and console inspection.
> Example: `@reproduce-bug 123`

Look at the GitHub issue provided and read the issue description and comments.

Then, spawn sub-agents in parallel to reproduce the bug:

1. Spawn a sub-agent to explore the Rails console for relevant data and state
2. Spawn a sub-agent to investigate AppSignal logs for error traces and context

Then think about the places it could go wrong looking at the codebase. Look for logging output that could help.

Then, run sub-agents in parallel again to find any logs that could help reproduce the bug:

1. Spawn a sub-agent to explore the Rails console with new hypotheses
2. Spawn a sub-agent to investigate AppSignal logs with refined search terms

Keep running these agents until there is a good understanding of what is going on.

**Reference Collection:**

- [ ] Document all research findings with specific file paths (e.g., `app/services/example_service.rb:42`)

Then, add a comment to the issue with the findings and how to reproduce the bug.
