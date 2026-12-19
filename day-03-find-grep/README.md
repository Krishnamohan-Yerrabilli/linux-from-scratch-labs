# Day 03 — Config Hunt with find & grep

## Problem
Find the database config file containing `PORT=9090` inside a nested directory tree and save the proof to `report.txt`.

## Key Mechanics
- `mkdir -p`: creates nested parent/child directories idempotently.
- `find <dir> -name "*.conf"`: locates files by name pattern recursively.
- `grep -r "pattern" <dir>`: searches recursively inside all files.
- `grep -r --exclude=report.txt "PORT=9090" omega_sim > omega_sim/report.txt`: prevents grep from reading its own output file.

## Troubleshooting Log
1. Redirected output into the same directory being searched:
   `grep: omega_sim/report.txt: input file is also the output`
   Fixed using `--exclude=report.txt`.
2. Redirected into a directory path by mistake (`omega_sim > omega_sim`), zsh returned `is a directory`.
3. Log contains terminal ANSI escape sequences due to interactive editing; supplementary clean proof saved in `proof_report.log`.

## Why It Matters in DevOps
Configs across `/etc`, `/opt`, `/var` are not labeled in a GUI. `find` + `grep -r` finds the exact port/service config in seconds and produces an auditable report for incident handoff.

## Raw Evidence
- `terminal_session.log` (raw debugging + `--exclude` fix)
- `proof_report.log` / `proof.png` (`cat omega_sim/report.txt` output)
