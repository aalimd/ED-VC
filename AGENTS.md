# ED-VC — independent project

- ED-VC is the MNGHA Jeddah tele-emergency presentation. Its canonical checkout on this machine is `/Applications/XAMPP/xamppfiles/htdocs/ED VC`.
- The sole Git remote is `origin`, pointing to `https://github.com/aalimd/ED-VC.git` (the equivalent GitHub SSH URL is also valid). Production is `main`, served at `https://vc.zahrani.net/`.
- Never edit, merge, fetch into, or push to a sibling application (including `EM-CPs` / `aalimd/EMPocket`) while working on ED-VC. Treat shared parent directories as out of scope.
- Run `sh scripts/verify-project.sh --local` before changing or publishing files; stop if the identity, repository, or remote check fails. Do not add additional writable remotes or bypass guards.
- Always inspect `git status`, `git diff`, and the exact target repository before committing. Publish through a reviewed branch; never force-push or change deployment bindings during ordinary work.
- Use the tracked pre-push hook (`git config --local core.hooksPath .githooks`) after checking whether there is an existing hook to preserve. GitHub branch protection and the required `ED-VC identity` check must enforce this policy remotely; a local hook alone is not a security boundary.
- The hosting build must run `sh scripts/verify-project.sh --content` before deployment and use this project's output only. Verify `vc.zahrani.net` shows the correct presentation after every release.
- Keep all secrets, environment files, credentials and private files out of commits and public build artifacts.
