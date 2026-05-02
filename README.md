# claude-conventional-commits

A Claude Code skill that generates [Conventional Commits](https://www.conventionalcommits.org/) v1.0.0 compliant git commit messages.

## Overview

This skill analyzes your git diffs, detects commit types, scopes, and breaking changes, then produces ready-to-use commit messages following the Conventional Commits specification.

## Features

- **Smart type detection** — Automatically identifies `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, or `revert`
- **Scope inference** — Extracts affected modules/directories from changed files
- **Breaking change detection** — Identifies API removals, signature changes, and schema changes
- **Length validation** — Enforces 72-character subject line limit
- **Interactive workflow** — Presents message, allows editing/regeneration before committing
- **Multiple authors** — Supports Co-Authored-By footer for pair programming

## Installation

### Option 1: Setup Script (Recommended)

```bash
git clone https://github.com/yourusername/claude-conventional-commits.git
cd claude-conventional-commits
chmod +x setup.sh
./setup.sh
```

### Option 2: Manual

```bash
# Clone directly to your Claude skills directory
git clone https://github.com/yourusername/claude-conventional-commits.git ~/.claude/skills/conventional-commits
```

## Usage

Invoke the skill using:

```
/conventional-commits
```

or the shorthand:

```
/cc
```

When invoked, the skill will:
1. Analyze your staged (or unstaged) git changes
2. Detect the appropriate commit type and scope
3. Check for breaking changes
4. Generate a properly formatted commit message
5. Present it for your review
6. Execute the commit when you confirm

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

## Commit Types

| Type | Description |
|------|-------------|
| `feat` | New feature or capability |
| `fix` | Bug fix |
| `docs` | Documentation only |
| `style` | Formatting, semicolons, etc. (no code change) |
| `refactor` | Code change that neither fixes a bug nor adds a feature |
| `perf` | Performance improvement |
| `test` | Adding or correcting tests |
| `build` | Build system, dependencies, package manager |
| `ci` | CI/CD configuration |
| `chore` | Other changes that don't modify src or test files |
| `revert` | Reverting a previous commit |

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT
