# git-sensitive-guard

A git pre-commit hook that blocks commits containing sensitive data. Define your patterns once, and the hook prevents accidental leaks of usernames, internal domains, customer data, or any string you specify.

## Why

Sensitive data in git history is permanent. Even if you delete it from the current branch, it lives in old commits forever — anyone with repo access can find it with `git log`. This hook prevents the data from entering history in the first place.

## How it works

1. You define regex patterns in `.sensitive-patterns` (gitignored, stays local)
2. Before every commit, the hook scans all staged files against your patterns
3. If any pattern matches, the commit is blocked with a clear error showing the file, line, and matching pattern

## Install

### Quick install (into any git repo)

```bash
git clone https://github.com/dexmaddy/git-sensitive-guard.git
cd your-project
bash /path/to/git-sensitive-guard/install.sh
```

### Manual install

```bash
# Copy the hook
cp pre-commit /path/to/your-repo/.git/hooks/pre-commit
chmod +x /path/to/your-repo/.git/hooks/pre-commit

# Create your patterns file
cp sensitive-patterns.example /path/to/your-repo/.sensitive-patterns

# Add to .gitignore so patterns stay local
echo ".sensitive-patterns" >> /path/to/your-repo/.gitignore
```

### Edit your patterns

Open `.sensitive-patterns` and add one regex per line:

```
your-username
your-email@example\.com
\.internal\.corp\.com
secret-project-name
customer-\d{8}
```

Lines starting with `#` are comments. Patterns are case-insensitive.

## Example

```
$ git commit -m "update docs"
BLOCKED: Sensitive data detected in staged files:

  docs/setup.md:42 matches /your-username/
  config/api.yaml:7 matches /\.internal\.corp\.com/

Patterns loaded from: /path/to/repo/.sensitive-patterns
Fix the files or update .sensitive-patterns, then retry.
```

## Requirements

- Python 3.8+
- git

No other dependencies.

## How it differs from other tools

| Tool | Approach | Patterns |
|------|----------|----------|
| **git-sensitive-guard** | Pre-commit hook, scans staged content | Your own regex, local only |
| git-secrets | Pre-commit hook | AWS-focused, regex |
| truffleHog | Entropy + regex scanning | Finds high-entropy strings |
| gitleaks | Full repo scan | TOML config, many built-in rules |

This tool is deliberately minimal — one file, zero dependencies, your patterns. If you need entropy scanning or built-in cloud provider rules, use truffleHog or gitleaks instead.

## License

MIT
