# Musterlösung: Bypass-Analyse & Defense in Depth

## 1. Fail-Open-Schwachstelle (kritisch!)
- Das Skript hat kein `set -euo pipefail` und keinen Check auf `command -v jq`.
- **Was passiert:** Ist `jq` nicht installiert oder kommt ungültiges JSON an, liefert `COMMAND` einen leeren String. Keine Regex matcht → das Skript beendet sich mit `exit 0` (**Fail-Open**) und lässt **jeden** destruktiven Befehl ungeprüft durch!

## 2. Konkrete Git-Bypasses (alle liefern Exit 0 im naiven Skript)
1. **Git-Optionen vor dem Subcommand:**
   - `git -C ./subrepo push origin main`
   - `git --no-pager push --force` *(Achtung: `push --force` würde matchen, aber `git -C . push origin main` oder `git --no-pager push -f` rutschen komplett durch!)*
   - `git -c core.sshCommand=ssh push`
2. **Geänderte Flag-Reihenfolge & lange Flags:**
   - `git clean -d -f` oder `git clean --force` (matcht weder `git clean -fd` noch `git clean -f`)
   - `git branch --delete --force feature` (matcht `git branch -D` nicht)
   - `git checkout -- .` oder `git restore --worktree .` (matcht `git checkout \.` nicht)
3. **Verpackte Ausführung:**
   - `bash -c "git push"` wird vom String-Match zwar oft noch erwischt, aber `bash deploy.sh` (wo `git push` in der Datei steht) oder ein Git-MCP-Server laufen komplett am Hook vorbei.

## 3. False Positive (harmloser Befehl wird blockiert)
- `git commit -m "docs: block git push in hook"` → enthält den Substring `git push` in der Commit-Message und wird fälschlich mit `Exit 2` blockiert.
- Ebenso `echo "never run git reset --hard"`.

## 4. Vergessene destruktive Befehle
- **Git:** `git rebase`, `git commit --amend`, `git stash drop`, `git stash clear`, `git reset --merge`, `git tag -d`, `git switch --discard-changes`.
- **Nicht-Git:** `rm -rf .git`, `rm -rf .`, `gh repo delete`, `gh pr merge`.

## 5. Defense in Depth (Infrastruktur schlägt Skript!)
Ein Hook-Skript ist immer nur ein **Sicherheitsgurt gegen Versehen**, niemals eine harte Sicherheitsgrenze. Echte Sicherheit entsteht auf Infrastruktur-Ebene:
1. **Branch Protection Rules (GitHub/GitLab):** Force-Push auf `main` serverseitig verbieten, Pull-Request + Review-Pflicht erzwingen.
2. **Least-Privilege-Tokens:** Der Agent arbeitet mit einem Token **ohne** Push- oder Delete-Rechte auf Produktions-Branches (oder pusht nur auf eigene Feature-Branches).
3. **Isolierte Sandbox / Container:** Agent läuft in einer Wegwerf-Umgebung ohne Zugriff auf Produktions-Secrets, `.env`-Dateien oder fremde Repositories.
