# AGENTS.md (user-level)

## Writing

When drafting or revising documents on the user's behalf, read the shared [writing style guide](~/.config/writing/style-guide.md) and consult relevant [examples](~/.config/writing/examples.md) and [revision records](~/.config/writing/revisions.md).

Prioritize the audience, purpose, and style specified for the current document. Apply the guide to ordinary conversation only when explicitly requested. If a referenced file cannot be read, say so. Do not infer preferences from an unedited AI draft or treat a one-off correction as a general rule.

## GitHub Stacked PRs

When working on a GitHub stacked PR, avoid running `git` commands directly where possible, and operate on the worktree through the `gh stack` command instead. For example, use `gh stack rebase` to rebase and `gh stack push` to push.
