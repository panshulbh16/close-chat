---
name: close-chat
description: Check whether it is safe to close or archive this conversation. Use for “can I close this chat?”, “anything pending from this thread?”, or a final check for related PRs and action items. Skip general PR reviews, account-wide task searches, and requests to close a PR.
---

Perform a read-only check. Never close the chat, change files, post, merge, or start or stop jobs during this check.

1. Reconcile the visible conversation with the latest user instructions. Identify requested outcomes, commitments, unanswered questions, approvals, promised tests, running jobs and follow-ups. Require evidence of completion. Exclude canceled work, optional suggestions and unrelated changes. Distinguish a request to open a PR from a request to see it merged.
2. For each repository involved, confirm the worktree and branch. Inspect `git status --short --branch` and compare relevant commits with the remote when possible. A cached upstream can be stale. Flag relevant uncommitted or unpushed work and explain where it lives. Respect intentionally local deliverables. Skip Git for unrelated tasks.
3. Check each linked PR and look for PRs on branches used in this chat. Use a GitHub connector or `gh pr list --repo OWNER/REPO --head BRANCH --state all --json number,url,state,headRefOid,headRepositoryOwner`. Match fork owner and commits to avoid unrelated results. For each match use live details such as `gh pr view URL --json url,state,isDraft,reviewDecision,mergeStateStatus,statusCheckRollup,headRefOid`. Inspect unresolved review threads when relevant and available. Report drafts, failing or pending checks, requested changes, conflicts, and outstanding reviews. A closed PR may be unmerged. Check for newer local work even after merge.
4. Identify anything that depends on keeping this session alive, including monitoring or unsaved context. If conversation history, remote status or job state is materially uncertain, say exactly what could not be verified. Never turn a failed lookup into “none pending”.

Lead with one verdict, choosing the first applicable one.

- **Keep open** if a requested step still needs this session, work could be lost, or a required handoff is missing.
- **Unable to verify** if a material gap prevents a decision.
- **Safe to close with follow-up** if remaining work is durably recorded elsewhere and can continue independently, such as a PR awaiting review.
- **Safe to close** if all requested outcomes are accounted for and nothing remains.

Keep the reply brief. Include the related PR links and states or say none found within the checked scope, unavailable, or inapplicable. For each outstanding action give the owner if known, next step and where to resume. Distinguish action needed now from waiting. If everything is done, one sentence suffices.
