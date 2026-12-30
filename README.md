# Gitleaks pre-commit hook

Before each commit, [gitleaks](https://github.com/gitleaks/gitleaks) scans the staged changes. If it finds a secret (for example a Telegram bot token), the commit is rejected.

## Setup
1. Install gitleaks (https://github.com/gitleaks/gitleaks#installing), e.g. `brew install gitleaks`.
2. Install the hook:
   ```
   cp scripts/pre-commit .git/hooks/pre-commit
   chmod +x .git/hooks/pre-commit
   ```

## Check that it works
```
echo 'TELE_TOKEN=7123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsaw9' > test.env
git add test.env
git commit -m "test"   # rejected by the hook
git reset test.env && rm test.env
```
