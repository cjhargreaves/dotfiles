# Secrets

All personal API keys live in `~/.secrets.env` (KEY=value, chmod 600).

- To see what's available, list names only: `grep -oE '^[A-Z0-9_]+' ~/.secrets.env`
- Never `cat`/print/read the values. Copy needed lines into a project's `.env` without displaying them, e.g.
  `grep -E '^(OPENAI_API_KEY|FIRECRAWL_API_KEY)=' ~/.secrets.env >> .env`
- Make sure `.env` is in the project's `.gitignore` before writing to it.
- New keys the user gives you: append to `~/.secrets.env`, not to project files.
