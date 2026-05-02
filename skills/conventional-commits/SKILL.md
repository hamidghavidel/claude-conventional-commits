---
name: conventional-commits
version: 1.0.0
description: |
  Generate Conventional Commits v1.0.0 compliant git commit messages from staged changes.
  Analyzes git diff, detects type/scope/breaking changes, and produces a ready-to-use
  commit message. Use when asked to "commit", "write a commit message", "conventional commit",
  or before any git commit. Invoke as /conventional-commits or /cc.
allowed-tools:
  - Bash
  - Read
  - AskUserQuestion
---

# /conventional-commits — Generate Conventional Commit Messages

Generate git commit messages that follow the Conventional Commits v1.0.0 specification.

## Workflow

### Step 1: Gather context

Run these commands to understand the current state:

```bash
# Check if we're in a git repo
git rev-parse --git-dir 2>/dev/null || echo "NOT_A_REPO"

# Get current branch
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")

# Check staged changes
git diff --cached --stat 2>/dev/null || echo "NO_STAGED_CHANGES"

# Show the actual diff (truncated if very large)
git diff --cached 2>/dev/null | head -300

# If no staged changes, check unstaged changes
git diff --stat 2>/dev/null || echo "NO_UNSTAGED_CHANGES"
git diff 2>/dev/null | head -300

# Recent commit history for context
git log --oneline -10 2>/dev/null || echo "NO_HISTORY"
```

### Step 2: Analyze changes

Based on the diff output, determine:

1. **Type** — Choose ONE:
   - `feat` — new feature or capability
   - `fix` — bug fix
   - `docs` — documentation only
   - `style` — formatting, semicolons, etc. (no code change)
   - `refactor` — code change that neither fixes a bug nor adds a feature
   - `perf` — performance improvement
   - `test` — adding or correcting tests
   - `build` — build system, dependencies, package manager
   - `ci` — CI/CD configuration
   - `chore` — other changes that don't modify src or test files
   - `revert` — reverting a previous commit

2. **Scope** — Optional parenthetical context from affected files/directories:
   - Use the main directory or module name (e.g., `auth`, `api`, `db`, `frontend`)
   - If multiple unrelated areas are touched, omit scope
   - Keep it short (one word, max two)

3. **Breaking change** — Check for:
   - Deletions of public APIs/functions
   - Changes to function signatures
   - Removed configuration options
   - Database schema changes that aren't backward compatible
   - Mark with `!` after type/scope if breaking

4. **Description** — Imperative mood, lowercase, no period at end:
   - "add user authentication" not "added user authentication"
   - "fix memory leak in cache" not "fixes memory leak"
   - Max 72 characters for the subject line

5. **Body** — Optional, include when:
   - The change needs explanation beyond the summary
   - Multiple distinct changes are bundled
   - There's a migration path or deprecation note
   - Separate from subject with a blank line

6. **Footer** — Optional, include when:
   - `BREAKING CHANGE: <description>` for breaking changes
   - `Fixes #<issue>` or `Closes #<issue>` for issue references
   - `Co-Authored-By: Name <email>` for multiple authors

### Step 3: Generate commit message

Construct the message following this exact format:

```
<type>[optional scope][!]: <description>

[optional body]

[optional footer(s)]
```

Rules:
- Subject line (type + scope + description) MUST be <= 72 characters
- Use imperative mood in description
- Do NOT end description with a period
- Separate body from subject with one blank line
- Each footer on its own line, separated from body by one blank line
- Breaking change indicator: `!` after type/scope OR `BREAKING CHANGE:` footer (or both)

### Step 4: Present to user

Output the generated commit message in a fenced code block.

Then ask the user:

> Generated commit message based on your changes. Want to use it?

Options:
- A) Yes — commit with this message
- B) Edit — let me modify it
- C) Regenerate — analyze again and produce a new one
- D) Cancel — do nothing

If A: Create a temporary file with the message plus AI metadata footer and run `git commit -F <tmpfile>`, or use `make commit` if the project supports it
If B: Present the message again and wait for the user's edited version, then commit
If C: Go back to Step 2 with a fresh analysis
If D: Stop

## Examples

**Simple feature:**
```
feat(auth): add OAuth2 login support
```

**Bug fix with scope:**
```
fix(cache): resolve race condition in TTL cleanup
```

**Breaking change:**
```
feat(api)!: remove deprecated v1 endpoints

BREAKING CHANGE: The /api/v1/* endpoints have been removed.
Migrate to /api/v2/* before upgrading.
```

**With body and footer:**
```
feat(db): add connection pooling

Replace single connections with a pooled approach
to handle increased load. Pool size is configurable
via DATABASE_POOL_SIZE env var.

Closes #342
```

**Documentation:**
```
docs(readme): update installation instructions
```

**Chore:**
```
chore(deps): upgrade golang to 1.24
```

## Notes

- If no changes are staged, suggest running `git add` first or analyze unstaged changes
- For very large diffs (>100 files), focus on the primary change and use `chore` or the dominant type
- When in doubt between `feat` and `fix`, prefer `fix` if the change corrects existing behavior
- Scope is optional but recommended for monorepos or multi-module projects
- Never generate commit messages for empty commits
