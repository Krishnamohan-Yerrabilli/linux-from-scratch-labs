# Day 07 — Log Parsing Pipelines & Archiving

## Problem
A web server `access.log` contains client IPs and HTTP status codes. Without manually reading the file, extract the top 2 IPs by request count, filter out non-200 failed requests, archive the log into `.tar.gz`, verify its contents, and extract into a separate `restore/` directory as proof.

## Key Mechanics
- `cut -d' ' -f1`: splits each line by space and selects column 1 (IP).
- `sort | uniq -c`: must sort first so identical lines are adjacent before `uniq` counts them.
- `sort -nr | head -2`: numeric reverse sort gets top hits.
- `grep -v " 200$"`: `-v` inverts match; `$` anchors `200` to end of line so URLs with `200` inside are preserved.
- `tar -czf`: create + gzip + file.
- `tar -tzf`: list contents without extracting.
- `tar -xzf ... -C dir`: extract into target directory (uppercase `-C` = change directory).

## Troubleshooting Log
1. `uniq -nr` → `invalid option -- 'n'`: `-n`/`-r` belong to `sort`, not `uniq`. `uniq` takes `-c`. Fixed with `sort | uniq -c | sort -nr | head -2`.
2. `tar -xzf ... -c restore/` → `You may not specify more than one '-Acdtrux'`: lowercase `-c` means create and conflicts with `-x` extract. Fixed using uppercase `-C restore/`.
3. `mkdir restore` → `File exists`: failed when re-running after partial setup; fixed with `mkdir -p restore`.
4. Verified extraction with `cat restore/access.log` and failure filtering with `grep -v " 200$" access.log`.

## Why It Matters in DevOps
Logs at scale are too large to read manually. Piping small tools (`cut | sort | uniq -c | sort -nr | head`) turns raw text into security metrics. `tar` archiving is standard for preserving incident evidence and backups. Knowing `-c` vs `-C` and `$` anchoring prevents silent errors in production scripts.

## Raw Evidence
- `web_logs/access.log`
- `web_logs/access_log.tar.gz`
- `web_logs/restore/access.log`
- `terminal-session.log`
- `proof.png`
