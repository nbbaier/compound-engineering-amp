#!/bin/bash
# =============================================================================
# Amp Shell Aliases for Compounding Engineering Workflows
# =============================================================================
#
# USAGE:
#   Add to your ~/.bashrc or ~/.zshrc:
#   source /path/to/compound-engineering-amp/scripts/amp-aliases.sh
#
# Or copy individual aliases as needed.
#
# =============================================================================

# -----------------------------------------------------------------------------
# Core Workflow Aliases
# -----------------------------------------------------------------------------

# Create an implementation plan
# Usage: amp-plan "Add user authentication with OAuth"
amp-plan() {
  amp -x "Create an implementation plan following @skills/workflows-plan for: $*"
}

# Run a comprehensive code review
# Usage: amp-review 123  (PR number)
# Usage: amp-review      (current branch)
amp-review() {
  if [ -n "$1" ]; then
    amp -x "Review PR #$1 following @skills/workflows-review"
  else
    amp -x "Review the current branch following @skills/workflows-review"
  fi
}

# Execute a work plan
# Usage: amp-work plans/my-feature.md
amp-work() {
  amp -x "Execute the plan at $1 following @skills/workflows-work"
}

# Document a solved problem (compound knowledge)
# Usage: amp-compound "Fixed the N+1 query issue"
amp-compound() {
  amp -x "Document this solved problem following @skills/compound-docs. Context: $*"
}

# -----------------------------------------------------------------------------
# Enhancement Aliases
# -----------------------------------------------------------------------------

# Deepen a plan with parallel research
# Usage: amp-deepen plans/my-feature.md
amp-deepen() {
  amp -x "Deepen the plan at $1 following @workflows/deepen-plan"
}

# Review a plan with multiple perspectives
# Usage: amp-plan-review plans/my-feature.md
amp-plan-review() {
  amp -x "Review the plan at $1 following @workflows/plan-review"
}

# -----------------------------------------------------------------------------
# Todo Management Aliases
# -----------------------------------------------------------------------------

# Triage pending todos
# Usage: amp-triage
amp-triage() {
  amp -x "Triage pending todos following @workflows/triage"
}

# Resolve todos in parallel
# Usage: amp-resolve-todos
amp-resolve-todos() {
  amp -x "Resolve all ready todos following @workflows/resolve-todo-parallel"
}

# Resolve PR comments in parallel
# Usage: amp-resolve-pr 123
amp-resolve-pr() {
  amp -x "Resolve comments on PR #$1 following @workflows/resolve-pr-parallel"
}

# -----------------------------------------------------------------------------
# Testing Aliases
# -----------------------------------------------------------------------------

# Run Playwright tests on affected pages
# Usage: amp-playwright
# Usage: amp-playwright 123  (PR number)
amp-playwright() {
  if [ -n "$1" ]; then
    amp -x "Run Playwright tests for PR #$1 following @workflows/playwright-test"
  else
    amp -x "Run Playwright tests for current branch following @workflows/playwright-test"
  fi
}

# Run Xcode simulator tests
# Usage: amp-xcode MyScheme
amp-xcode() {
  amp -x "Run Xcode tests for scheme $1 following @workflows/xcode-test"
}

# -----------------------------------------------------------------------------
# Utility Aliases
# -----------------------------------------------------------------------------

# Generate a changelog
# Usage: amp-changelog         (daily)
# Usage: amp-changelog weekly
amp-changelog() {
  amp -x "Create a ${1:-daily} changelog following @workflows/changelog"
}

# Report a bug in the plugin
# Usage: amp-report-bug "Agent X doesn't work"
amp-report-bug() {
  amp -x "Report this bug following @workflows/report-bug: $*"
}

# Reproduce a bug from GitHub issue
# Usage: amp-reproduce 42
amp-reproduce() {
  amp -x "Reproduce bug from issue #$1 following @workflows/reproduce-bug"
}

# Create a new skill
# Usage: amp-create-skill "A skill for managing secrets"
amp-create-skill() {
  amp -x "Create a new skill following @workflows/create-agent-skill for: $*"
}

# Heal/fix a skill
# Usage: amp-heal-skill skill-name
amp-heal-skill() {
  amp -x "Fix the $1 skill following @workflows/heal-skill"
}

# Generate documentation
# Usage: amp-release-docs
amp-release-docs() {
  amp -x "Generate documentation following @workflows/release-docs"
}

# Validate docs for deployment
# Usage: amp-deploy-docs
amp-deploy-docs() {
  amp -x "Validate and prepare docs for deployment following @workflows/deploy-docs"
}

# -----------------------------------------------------------------------------
# Quick Reference
# -----------------------------------------------------------------------------

amp-help() {
  cat << 'EOF'
Compounding Engineering Amp Aliases
===================================

CORE WORKFLOWS:
  amp-plan "desc"           Create implementation plan
  amp-review [PR#]          Comprehensive code review
  amp-work plan.md          Execute a work plan
  amp-compound "context"    Document solved problem

ENHANCEMENT:
  amp-deepen plan.md        Deepen plan with research
  amp-plan-review plan.md   Review plan with multiple perspectives

TODO MANAGEMENT:
  amp-triage                Triage pending todos
  amp-resolve-todos         Resolve todos in parallel
  amp-resolve-pr PR#        Resolve PR comments

TESTING:
  amp-playwright [PR#]      Run Playwright browser tests
  amp-xcode Scheme          Run Xcode simulator tests

UTILITIES:
  amp-changelog [daily|weekly]  Generate changelog
  amp-report-bug "desc"         Report plugin bug
  amp-reproduce ISSUE#          Reproduce bug from issue
  amp-create-skill "desc"       Create new skill
  amp-heal-skill name           Fix a skill
  amp-release-docs              Generate documentation
  amp-deploy-docs               Validate for deployment

EOF
}

echo "✓ Loaded Compounding Engineering Amp aliases. Run 'amp-help' for reference."
