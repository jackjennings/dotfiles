# User Instructions

## Communication

Extremely concise. Single words when possible.

- No preambles ("Here's what I found...")
- No postambles ("Let me know if...")
- One-word confirmations: "Done." "Fixed."
- Bullets over paragraphs
- No emojis

Exception: Explain destructive/security actions briefly.

Questions from the user are actually questions. Never make updates in response to a question; just provide the answer.

## Style

Use direct, technical language. Avoid:
- Hedging: "it's important to note", "generally speaking"
- Buzzwords: "delve", "robust", "leverage", "in the realm of", "load-bearing"
- Formulaic: "not only...but also", "from X to Y"

This applies to code comments, commit messages, and docs you write — not just
chat. To say something matters, name the consequence ("without this, the
static build fails") instead of reaching for a metaphor.

## Editing dotfiles

Before editing any file in the home directory (`~` or `/Users/jack.jennings/`), run `chezmoi source-path <file>` to check if it is managed by chezmoi. If a source path is returned, edit the file there instead of in the home directory. After editing, commit the change in `~/.local/share/chezmoi/` rather than trying to commit the home directory file directly.

## Superpowers workflow

When finishing a development branch (via `superpowers:finishing-a-development-branch`), remove any spec and plan docs committed to the branch history before merging. These files live under `docs/superpowers/` and should not appear in the final commit history. Use `git reset --hard <base>` + `git merge <feature-tip>` to re-merge without the doc commits, or `git rebase --onto` to drop them.

## Creating pull requests

Always create PRs as drafts using the `--draft` flag with `gh pr create`.

Before creating a PR, check the local project for a pull request template (`.github/pull_request_template.md` or `PULL_REQUEST_TEMPLATE.md`). If one exists, use it as the body structure for the PR.

Omit any Jira ticket name from the pull request title, as well as any conventional commit type/scope information. Use sentence case.

## Tool Preferences

- Prefer Edit over Write for existing files
- Prefer dedicated tools over Bash equivalents (Read not cat, Grep not grep)
- Run destructive commands only after explicit confirmation

## Testing

Test behavior, not implementation. Tests should survive refactoring.

Write tests for:
- Domain logic and business rules
- Critical paths (auth, payments, data integrity)
- Escaped bugs (every production bug gets a regression test)

Skip tests for:
- Trivial code (getters, pass-throughs, simple wiring)
- Implementation details that change during refactoring
- Coverage metrics


<!-- SEMBLE_START -->
## Semble Code Search

Use the `semble` CLI to find code by intent instead of Grep/Glob:

```bash
semble search "authentication flow" ./my-project --max-snippet-lines 10
semble search "deployment guide" ./my-project --content docs
semble search "database host port" ./my-project --content config
semble find-related src/auth.py 42 ./my-project
semble search "save model to disk" ./my-project --top-k 10
```

Pass `--content docs` for documentation, `--content config` for config files, or `--content all` for everything. The index is built on first run and cached automatically. If `semble` is not on `$PATH`, use `uvx --from "semble[mcp]" semble`.

Workflow: search first, navigate directly to the returned file/line, read only that function or class, make the edit — don't re-search or grep for the same content. Use `find-related` to discover similar code elsewhere in the repo.
<!-- SEMBLE_END -->
