# Day 01 — Process Management & SIGKILL

## Problem
A rogue background process is consuming resources. Find its PID, terminate it, and verify it is gone.

## Key Mechanics
- `&` runs a command in the background.
- `ps aux | grep "[s]leep"` filters active processes without matching the grep command itself.
- `kill -9 <PID>` sends `SIGKILL` (immediate kernel termination).

## Commands Used
```bash
sleep 1000 &
ps aux | grep "sleep"
kill -9 <PID>
ps aux | grep "sleep"

Troubleshooting Log
First kill -9 288916 failed: no such process (wrong PID read/typed).

Corrected to actual PID 289916 from ps output; process terminated with [1] + killed.

Why It Matters in DevOps
Production servers leak hung workers, stale jobs, or runaway processes. Rebooting destroys uptime; targeting the exact PID via ps/ss/kill isolates and resolves the fault safely.
