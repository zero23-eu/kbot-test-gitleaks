# Gitleaks pre-commit hook

Before each commit, [gitleaks](https://github.com/gitleaks/gitleaks) scans the staged changes. If it finds a secret (for example a Telegram bot token), the commit is rejected.

## Setup
Run inside your git repository (installs gitleaks for your OS if missing, installs the hook and enables it):
```
curl -fsSL https://raw.githubusercontent.com/zero23-eu/kbot-test-gitleaks/main/scripts/install.sh | sh
```
Make sure `~/.local/bin` is in your `PATH`.

Enable / disable the hook:
```
git config hooks.gitleaks true
git config hooks.gitleaks false
```

## Check that it works
```
echo 'TELEGRAM_TOKEN=7123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsaw9' > test.env
git add test.env
git commit -m "test"   # rejected by the hook
git reset test.env && rm test.env
```

## Result

![gitleaks pre-commit result](docs/gitleaks-test.png)
