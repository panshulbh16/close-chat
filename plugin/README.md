# Close Chat

Ask "Can I close this chat?" for a read-only check of unfinished work, Git changes and related pull requests.

## Data handling

The agent may read names, usernames and review comments in visible chat history and GitHub results. For live checks it may send repository names, branch names, commit IDs and pull request identifiers to GitHub through your configured connector or GitHub CLI. Git may contact the configured repository host to compare commits. These services apply their own data policies. The plugin has no publisher-operated backend, analytics or data storage.
