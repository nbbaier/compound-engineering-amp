# Deepen Plan Workflow

**Usage:** `@workflows/deepen-plan` followed by the path to a plan file

This workflow takes an existing plan and enhances each section with parallel research sub-agents. Each major element gets dedicated research to find best practices, performance optimizations, UI/UX improvements, and real-world implementation examples.

**Note: The current year is 2025.** Use this when searching for recent documentation and best practices.

---

## Plan File

Provide the plan path when invoking this workflow. Example: `@workflows/deepen-plan plans/my-feature.md`

**If no plan path is provided:**

1. Check for recent plans: `ls -la plans/`
2. Ask: "Which plan would you like to deepen? Please provide the path (e.g., `plans/my-feature.md`)."

Do not proceed until a valid plan file path is provided.

---

## Main Tasks

### 1. Parse and Analyze Plan Structure

Read the plan file and extract:

-  Overview/Problem Statement
-  Proposed Solution sections
-  Technical Approach/Architecture
-  Implementation phases/steps
-  Code examples and file references
-  Acceptance criteria
-  Any UI/UX components mentioned
-  Technologies/frameworks mentioned (Rails, React, Python, TypeScript, etc.)
-  Domain areas (data models, APIs, UI, security, performance, etc.)

**Create a section manifest:**

```
Section 1: [Title] - [Brief description of what to research]
Section 2: [Title] - [Brief description of what to research]
...
```

### 2. Discover and Apply Available Skills

Dynamically discover all available skills and match them to plan sections.

**Step 1: Discover ALL available skills from ALL sources**

```bash
# 1. Project-local skills (highest priority)
ls .opencode/skills/

# 2. User's global skills
ls ~/.opencode/skills/
```

**Step 2: For each discovered skill, read its SKILL.md to understand what it does**

**Step 3: Match skills to plan content**

For each skill discovered:

-  Read its SKILL.md description
-  Check if any plan sections match the skill's domain
-  If there's a match, spawn a sub-agent to apply that skill's knowledge

**Step 4: Spawn a sub-agent for EVERY matched skill**

For each matched skill, spawn a sub-agent with this prompt:

> "You have the [skill-name] skill available. Use `@skill/[skill-name]` to load it.
>
> YOUR JOB: Apply this skill to the plan.
>
> 1. Load the skill with @skill/[skill-name]
> 2. Follow the skill's instructions exactly
> 3. Apply the skill to this content:
>
> [relevant plan section or full plan]
>
> 4. Return the skill's full output"

**Spawn ALL skill sub-agents in PARALLEL** - 10, 20, 30 skill sub-agents is fine.

### 3. Discover and Apply Learnings/Solutions

Check for documented learnings from `@workflows/compound`. These are solved problems stored as markdown files.

**LEARNINGS LOCATION - Check these exact folders:**

```
docs/solutions/           <-- PRIMARY: Project-level learnings
├── performance-issues/
├── debugging-patterns/
├── configuration-fixes/
├── integration-issues/
├── deployment-issues/
└── [other-categories]/
```

**Step 1: Find ALL learning markdown files**

```bash
find docs/solutions -name "*.md" -type f 2>/dev/null
```

**Step 2: Read frontmatter of each learning to filter**

Each learning file has YAML frontmatter with metadata:

```yaml
---
title: "N+1 Query Fix for Briefs"
category: performance-issues
tags: [activerecord, n-plus-one, includes, eager-loading]
module: Briefs
symptom: "Slow page load, multiple queries in logs"
root_cause: "Missing includes on association"
---
```

**Step 3: Filter - only spawn sub-agents for LIKELY relevant learnings**

Compare each learning's frontmatter against the plan:

-  `tags:` - Do any tags match technologies/patterns in the plan?
-  `category:` - Is this category relevant?
-  `module:` - Does the plan touch this module?

**SKIP learnings that are clearly not applicable.** SPAWN sub-agents for learnings that MIGHT apply.

**Step 4: Spawn sub-agents for filtered learnings**

For each learning that passes the filter, spawn a sub-agent with this prompt:

> "LEARNING FILE: [full path to .md file]
>
> 1. Read this learning file completely
> 2. This learning documents a previously solved problem
>
> Check if this learning applies to this plan:
>
> ---
>
> ## [full plan content]
>
> If relevant:
>
> -  Explain specifically how it applies
> -  Quote the key insight or solution
> -  Suggest where/how to incorporate it
>
> If NOT relevant after deeper analysis:
>
> -  Say 'Not applicable: [reason]'"

### 4. Launch Parallel Research Sub-Agents

For each major plan section, spawn a research sub-agent with this prompt:

> "Research best practices for: [Section title and technologies]
>
> ## Context from the plan:
>
> ## [Relevant section content]
>
> Find:
>
> 1. Current best practices (2024-2025)
> 2. Common pitfalls and how to avoid them
> 3. Performance optimizations
> 4. Concrete code examples
> 5. Authoritative documentation links
>
> Use web search to find recent articles, documentation, and real-world examples.
> Return actionable recommendations with code snippets."

**CRITICAL: Launch ALL research sub-agents in PARALLEL** - one per major section.

### 5. Discover and Run ALL Review Agents

Dynamically discover every available agent and run them ALL against the plan.

**Step 1: Discover ALL available agents**

```bash
# Project-local agents
find .opencode/agents -name "*.md" 2>/dev/null

# User's global agents
find ~/.opencode/agents -name "*.md" 2>/dev/null
```

**Step 2: Launch ALL agents in parallel**

For EVERY agent discovered, spawn a sub-agent with this prompt:

> "Review this plan using your expertise. Apply all your checks and patterns.
>
> ## Plan content:
>
> [full plan content]
> ---"

**CRITICAL RULES:**

-  Do NOT filter agents by "relevance" - run them ALL
-  Launch ALL agents in a SINGLE parallel batch
-  20, 30, 40 parallel agents is fine - use everything
-  Each agent may catch something others miss

### 6. Wait for ALL Agents and Synthesize Everything

Wait for ALL parallel agents to complete, then synthesize all findings.

**Collect outputs from ALL sources:**

1. **Skill-based sub-agents** - Each skill's full output
2. **Learnings/Solutions sub-agents** - Relevant documented learnings
3. **Research sub-agents** - Best practices, documentation, examples
4. **Review agents** - All feedback from every reviewer
5. **Web searches** - Current best practices and articles

**For each agent's findings, extract:**

-  Concrete recommendations (actionable items)
-  Code patterns and examples (copy-paste ready)
-  Anti-patterns to avoid (warnings)
-  Performance considerations
-  Security considerations
-  Edge cases discovered
-  Documentation links
-  Relevant learnings (past solutions that apply)

**Deduplicate and prioritize:**

-  Merge similar recommendations from multiple agents
-  Prioritize by impact (high-value improvements first)
-  Flag conflicting advice for human review
-  Group by plan section

### 7. Enhance Plan Sections

Merge research findings back into the plan, adding depth without changing the original structure.

**Enhancement format for each section:**

````markdown
## [Original Section Title]

[Original content preserved]

### Research Insights

**Best Practices:**

-  [Concrete recommendation 1]
-  [Concrete recommendation 2]

**Performance Considerations:**

-  [Optimization opportunity]
-  [Benchmark or metric to target]

**Implementation Details:**

```[language]
// Concrete code example from research
```
````

**Edge Cases:**

-  [Edge case 1 and how to handle]
-  [Edge case 2 and how to handle]

**References:**

-  [Documentation URL 1]
-  [Documentation URL 2]

````

### 8. Add Enhancement Summary

At the top of the plan, add a summary section:

```markdown
## Enhancement Summary

**Deepened on:** [Date]
**Sections enhanced:** [Count]
**Research agents used:** [List]

### Key Improvements
1. [Major improvement 1]
2. [Major improvement 2]
3. [Major improvement 3]

### New Considerations Discovered
- [Important finding 1]
- [Important finding 2]
````

### 9. Update Plan File

Write the enhanced plan:

-  Preserve original filename
-  Add `-deepened` suffix if user prefers a new file
-  Update any timestamps or metadata

---

## Quality Checks

Before finalizing:

-  [ ] All original content preserved
-  [ ] Research insights clearly marked and attributed
-  [ ] Code examples are syntactically correct
-  [ ] Links are valid and relevant
-  [ ] No contradictions between sections
-  [ ] Enhancement summary accurately reflects changes

---

## Post-Enhancement Options

After writing the enhanced plan, present these options:

**"Plan deepened at `[plan_path]`. What would you like to do next?"**

1. **View diff** - Show what was added/changed
2. **Run `@workflows/plan-review`** - Get feedback from reviewers on enhanced plan
3. **Start `@workflows/work`** - Begin implementing this enhanced plan
4. **Deepen further** - Run another round of research on specific sections
5. **Revert** - Restore original plan (if backup exists)

---

## Example Enhancement

**Before (from @workflows/plan):**

```markdown
## Technical Approach

Use React Query for data fetching with optimistic updates.
```

**After (from @workflows/deepen-plan):**

````markdown
## Technical Approach

Use React Query for data fetching with optimistic updates.

### Research Insights

**Best Practices:**

-  Configure `staleTime` and `cacheTime` based on data freshness requirements
-  Use `queryKey` factories for consistent cache invalidation
-  Implement error boundaries around query-dependent components

**Performance Considerations:**

-  Enable `refetchOnWindowFocus: false` for stable data to reduce unnecessary requests
-  Use `select` option to transform and memoize data at query level
-  Consider `placeholderData` for instant perceived loading

**Implementation Details:**

```typescript
const queryClient = new QueryClient({
   defaultOptions: {
      queries: {
         staleTime: 5 * 60 * 1000, // 5 minutes
         retry: 2,
         refetchOnWindowFocus: false,
      },
   },
});
```
````

**Edge Cases:**

-  Handle race conditions with `cancelQueries` on component unmount
-  Implement retry logic for transient network failures
-  Consider offline support with `persistQueryClient`

**References:**

-  https://tanstack.com/query/latest/docs/react/guides/optimistic-updates
-  https://tkdodo.eu/blog/practical-react-query

```

---

**NEVER CODE! Just research and enhance the plan.**
```
