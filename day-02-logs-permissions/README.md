# Day 02 — Permissions & Log Forensics

## Problem
A server crashed. You have a 1,000-line `server.log` locked with `000` permissions. Inject a fatal database error at a specific line, prove permission denial, restore access, search the error, and count occurrences.

## Key Mechanics
- `seq 1 1000 > server.log`: generates 1,000 numbered lines.
- `chmod 000`: removes all read/write/execute permissions.
- `chmod 600`: restores read/write only for owner (needed before `sed -i`).
- `sed -i 'Ns/.*/TEXT/'`: replaces entire line N in-place.
- `grep -n`: shows matching line numbers.
- `grep "pattern" | wc -l`: counts exact matches.

## Commands Used
```bash
seq 1 1000 > server.log
chmod 000 server.log
sed -i '500s/.*/Fatal Error in the database/' server.log
chmod 600 server.log
sed -i '500s/.*/Fatal Database Error/' server.log
grep -n "Fatal" server.log
grep "Fatal Database" server.log | wc -l

Troubleshooting Log
sed-i → command not found: missing space between sed and -i.

sed -i on 000 file → Permission denied: in-place edit requires write permission; restored with chmod 600.

sed -i '984s/Fatal Daabase Error Due to OOM/' → unterminated 's' command: missing replacement separator/pattern format; fixed with 984s/.*/.../.

Typo Daabase caused grep "Fatal Database" to count only 1 initially; after correcting via sed, count verified as 3.

Exit capitalised → command not found: shell commands are case-sensitive (exit).

Why It Matters in DevOps
Locked log files and permission errors halt debugging. chmod + sed -i + grep | wc -l are standard tools for fixing access, injecting test failures, and verifying error counts in production logs without opening huge files manually.
