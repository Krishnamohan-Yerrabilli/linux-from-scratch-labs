# Day 05 — Cron Scheduling & Argument-Driven Backup

## Problem
Automate the Day 4 backup script with `cron` so it runs every minute in the background. The script must validate `$1`, log timestamps, create a dated destination directory, and redirect stdout/stderr to a log file.

## Key Mechanics
- `crontab -e`: edits the user crontab (`EDITOR=nano`).
- `* * * * *`: runs every minute.
- Cron does not inherit your interactive terminal's `$PWD`; it starts jobs in `$HOME` (from `/etc/passwd`).
- `>> file 2>&1`: appends both stdout and stderr to the log.
- `$1_` is parsed as variable `1_` (empty); use `"${1}_"` or `"$1"_`.
- Cron failures are silent unless stderr is redirected to a log.

## Troubleshooting Log
1. Cron created paths under `/home/krishnamohan_...` and threw `Permission denied`: script used `$PWD`, but cron's `PWD` is `$HOME` (`/home/krishnamohan`). Fixed by hardcoding `BASE_DIR`.
2. Created nested `day-05-cron/home/...`: earlier crontab passed an absolute path as `$1` while script prepended `day-05-cron/`. Fixed by passing only the folder name.
3. `active_config` vs `active_configs` typo caused `cp: cannot stat`. Fixed path.
4. `input file is also the output` when `grep -r` wrote into the searched directory; fixed with `--exclude=report.txt`.
5. `rm -rf ~` unquoted tilde wiped `$HOME` dotfiles; labs survived and were backed up + pushed to GitHub.

## Why It Matters in DevOps
Cron runs unattended backups, log rotation, and health checks. Understanding cron's working directory, quoting/expansion rules, and redirection prevents silent failures in production.

## Raw Evidence
- `backup.sh`
- `cron.log`
- `backup.log`
- `terminal_session.log` / `terminal_session_continuation.log`
- `proof.png`
