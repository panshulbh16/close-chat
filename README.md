# Close Chat

**Can I close this coding session?** Ask Claude Code or Codex before you leave. Close Chat checks the conversation, local changes and related GitHub pull requests, then tells you what still needs your attention.

> **Safe to close with follow-up**  
> PR #42 is waiting for review. All changes are pushed and CI passed. You can close this session and resume from the PR when feedback arrives.

## Install

On macOS, Linux or WSL, run these commands to install for both tools.

```sh
git clone https://github.com/panshulbh16/close-chat.git
cd close-chat
sh install.sh
```

For one tool only, use `sh install.sh claude` or `sh install.sh codex` instead. The installer copies the skill to your home directory and skips existing installations.

## Use

In the conversation you want to check, invoke the skill or ask “Can I close this chat?” If the skill doesn't appear, restart the app.

| Tool | Command | Personal installation |
| --- | --- | --- |
| [Claude Code](https://code.claude.com/docs/en/skills) | `/close-chat` | `~/.claude/skills/close-chat/` |
| [Codex](https://developers.openai.com/codex/skills/) | `$close-chat` | `~/.agents/skills/close-chat/` |

For live PR checks, connect GitHub in your agent or authenticate the GitHub CLI with `gh auth login`. Git is only needed for repository checks.

## What the verdict means

| Verdict | Example |
| --- | --- |
| **Safe to close** | The requested fix is merged and no work remains. |
| **Safe to close with follow-up** | A reviewer needs to approve the linked PR. |
| **Keep open** | A test run still depends on this session. |
| **Unable to verify** | The agent cannot reach GitHub to confirm a required merge. |

The [skill](SKILL.md) instructs the agent to perform a read-only check. It does not close the chat or monitor work after you leave. Results depend on visible history and available tools. Work in other conversations may be missing.

## Update or remove

To update, run `git pull --ff-only` in the clone, then copy the updated `SKILL.md` and `agents/openai.yaml` into each installation you want to refresh. Back up local edits first. To uninstall, remove only the corresponding `close-chat` folder listed above.

[MIT License](LICENSE)
## Data handling

The agent may read names, usernames and review comments in visible chat history and GitHub results. For live checks it may send repository names, branch names, commit IDs and pull request identifiers to GitHub through your configured connector or GitHub CLI. Git may contact the configured repository host to compare commits. These services apply their own data policies. The plugin has no publisher-operated backend, analytics or data storage.
