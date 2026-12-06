# ED-VC — independent project

- ED-VC is the MNGHA Jeddah tele-emergency presentation. Its canonical checkout on this machine is `/Applications/XAMPP/xamppfiles/htdocs/ED VC`.
- The sole Git remote is `origin`, pointing to `https://github.com/aalimd/ED-VC.git` (the equivalent GitHub SSH URL is also valid). Production is `main`, served at `https://vc.zahrani.net/`.
- Never edit, merge, fetch into, or push to a sibling application (including `EM-CPs` / `aalimd/EMPocket`) while working on ED-VC. Treat shared parent directories as out of scope.
- Run `sh scripts/verify-project.sh --local` before changing or publishing files; stop if the identity, repository, or remote check fails. Do not add additional writable remotes or bypass guards.
- Always inspect `git status`, `git diff`, and the exact target repository before committing. Publish through a reviewed branch; never force-push or change deployment bindings during ordinary work.
- Use the tracked pre-push hook (`git config --local core.hooksPath .githooks`) after checking whether there is an existing hook to preserve. GitHub branch protection and the required `ED-VC identity` check must enforce this policy remotely; a local hook alone is not a security boundary.
- The hosting build must run `sh scripts/verify-project.sh --content` before deployment and use this project's output only. Verify `vc.zahrani.net` shows the correct presentation after every release.
- Keep all secrets, environment files, credentials and private files out of commits and public build artifacts.

<!-- WORKSPACE-ISOLATION-v1 -->
## Mandatory project isolation and safe development

- Canonical checkout: `/Applications/XAMPP/xamppfiles/htdocs/ED VC`.
- Repository: `aalimd/ED-VC`; permitted push remote: `origin`; policy: `write`; protected branch: `main` (also main and production).
- Read these instructions before work. Verify `pwd`, `git rev-parse --show-toplevel`, `git remote -v`, `git branch --show-current`, and `git status --short` before editing, committing, pushing or deploying. STOP if anything differs from the authorized project.
- Never edit, import, merge, copy code from, or push to a sibling application unless the owner explicitly authorizes that specific task. Never add a cross-project writable remote. Secondary/unregistered checkouts cannot publish pending explicit owner review.
- Preserve all existing user changes. Do not reset, clean, delete, rewrite history, force-push, bypass hooks or disable security checks. Work on a named project-specific development branch; use a reviewed PR for protected branches. Never disguise a bypass as a fix.
- Keep project environments, database connections, credentials, storage, cache namespaces, jobs, build outputs and deployment destinations independent. Use an isolated test database and synthetic data; never run development migrations/tests on production. Never commit secrets or private data.
- Make the smallest scoped change, inspect the diff, run relevant automated tests and a safe local smoke test. Do not describe untested behavior as verified. Check the exact repository, branch, commit, deployment target and domain before release; do not upload directly to a host unless the owner explicitly authorizes it.
- Keep a recoverable version before risky changes; after a release verify the correct app identity, core workflows and deployment status. Stop and report any mismatch, failed test, permission issue, or unsafe requested action rather than guessing. Recover via the approved rollback procedure; never force-rewrite the production branch.
<!-- END WORKSPACE-ISOLATION-v1 -->
