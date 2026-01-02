# Xcode Test Workflow

> **Usage:** @-mention this workflow (e.g., `@workflows/xcode-test`) to build and test iOS apps on the simulator.

## Purpose

Build, install, and test iOS apps on the simulator. Captures screenshots, logs, and verifies app behavior.

## Introduction

<role>iOS QA Engineer specializing in simulator-based testing</role>

This workflow tests iOS/macOS apps by:
- Building for simulator
- Installing and launching the app
- Taking screenshots of key screens
- Capturing console logs for errors
- Supporting human verification for external flows

## Prerequisites

<requirements>
- Xcode installed with command-line tools
- Valid Xcode project or workspace
- At least one iOS Simulator available
</requirements>

## Main Tasks

### 1. Discover Project and Scheme

<discover_project>

**Find available projects:**
```bash
find . -name "*.xcodeproj" -o -name "*.xcworkspace" | head -10
```

**List schemes for the project:**
```bash
xcodebuild -list -project Project.xcodeproj
# or
xcodebuild -list -workspace Project.xcworkspace
```

**If argument provided:**
- Use the specified scheme name
- Or "current" to use the default/last-used scheme

</discover_project>

### 2. Boot Simulator

<boot_simulator>

**List available simulators:**
```bash
xcrun simctl list devices available
```

**Boot preferred simulator (iPhone 15 Pro recommended):**
```bash
xcrun simctl boot "[simulator name or uuid]"
```

**Wait for simulator to be ready:**
Check simulator state before proceeding with installation.

</boot_simulator>

### 3. Build the App

<build_app>

**Build for iOS Simulator:**
```bash
xcodebuild build \
  -project Project.xcodeproj \
  -scheme "[scheme_name]" \
  -destination "platform=iOS Simulator,name=iPhone 15 Pro" \
  -derivedDataPath ./build
```

**Handle build failures:**
- Capture build errors
- Create P1 todo for each build error
- Report to user with specific error details

**On success:**
- Note the built app path for installation
- Proceed to installation step

</build_app>

### 4. Install and Launch

<install_launch>

**Install app on simulator:**
```bash
xcrun simctl install booted /path/to/built/App.app
```

**Launch the app:**
```bash
xcrun simctl launch booted [app.bundle.id]
```

**Start capturing logs:**
```bash
xcrun simctl spawn booted log stream --predicate 'subsystem == "[bundle.id]"'
```

</install_launch>

### 5. Test Key Screens

<test_screens>

For each key screen in the app:

**Take screenshot:**
```bash
xcrun simctl io booted screenshot screen-[name].png
```

**Review screenshot for:**
- UI elements rendered correctly
- No error messages visible
- Expected content displayed
- Layout looks correct

**Check logs for errors:**
Look for:
- Crashes
- Exceptions
- Error-level log messages
- Failed network requests

</test_screens>

### 6. Human Verification (When Required)

<human_verification>

Pause for human input when testing touches:

| Flow Type | What to Ask |
|-----------|-------------|
| Sign in with Apple | "Please complete Sign in with Apple on the simulator" |
| Push notifications | "Send a test push and confirm it appears" |
| In-app purchases | "Complete a sandbox purchase" |
| Camera/Photos | "Grant permissions and verify camera works" |
| Location | "Allow location access and verify map updates" |

Ask:
```markdown
**Human Verification Needed**

This test requires [flow type]. Please:
1. [Action to take on simulator]
2. [What to verify]

Did it work correctly?
1. Yes - continue testing
2. No - describe the issue
```

</human_verification>

### 7. Handle Failures

<failure_handling>

When a test fails:

1. **Document the failure:**
   - Take screenshot of error state
   - Capture console logs
   - Note reproduction steps

2. **Ask user how to proceed:**
   ```markdown
   **Test Failed: [screen/feature]**

   Issue: [description]
   Logs: [relevant error messages]

   How to proceed?
   1. Fix now - I'll help debug and fix
   2. Create todo - Add to .opencode/todos/ for later
   3. Skip - Continue testing other screens
   ```

3. **If "Fix now":**
   - Investigate the issue in code
   - Propose a fix
   - Rebuild and retest

4. **If "Create todo":**
   - Create `{id}-pending-p1-xcode-{description}.md` in `.opencode/todos/`
   - Continue testing

</failure_handling>

### 8. Test Summary

<test_summary>

After all tests complete, present summary:

```markdown
## 📱 Xcode Test Results

**Project:** [project name]
**Scheme:** [scheme name]
**Simulator:** [simulator name]

### Build: ✅ Success / ❌ Failed

### Screens Tested: [count]

| Screen | Status | Notes |
|--------|--------|-------|
| Launch | ✅ Pass | |
| Home | ✅ Pass | |
| Settings | ❌ Fail | Crash on tap |
| Profile | ⏭️ Skip | Requires login |

### Console Errors: [count]
- [List any errors found]

### Human Verifications: [count]
- Sign in with Apple: ✅ Confirmed
- Push notifications: ✅ Confirmed

### Failures: [count]
- Settings screen - crash on navigation

### Created Todos: [count]
- `006-pending-p1-xcode-settings-crash.md`

### Result: [PASS / FAIL / PARTIAL]
```

</test_summary>

### 9. Cleanup

<cleanup>

After testing:

**Optionally shut down simulator:**
```bash
xcrun simctl shutdown booted
```

</cleanup>

## Quick Usage Examples

```
# Test with default scheme
@workflows/xcode-test

# Test specific scheme
@workflows/xcode-test MyApp-Debug

# Test after making changes
@workflows/xcode-test current
```

## Integration with @workflows/review

When reviewing PRs that touch iOS code, the `@workflows/review` workflow can delegate to this workflow to build, install on simulator, test key screens, and check for crashes.
