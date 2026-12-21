# Day 06 — Systemd User Service (Watchdog / Heartbeat)

## Problem
Create a user-level systemd service that continuously runs a heartbeat script, tracks its state, logs output to the journal, auto-restarts on failure, and enables it for boot/session startup.

## Key Mechanics
- Unit file location (user level): `~/.config/systemd/user/heartbeat.service`
- `[Unit]`: metadata (`Description=...`)
- `[Service]`: `Type=simple`, absolute `ExecStart` (no `~`), `Restart=on-failure`
- `[Install]`: `WantedBy=default.target` (used only when running `enable`)
- `systemctl --user daemon-reload`: reload changed unit files from disk
- `systemctl --user start|stop|status heartbeat.service`
- `journalctl --user -u heartbeat.service -n 10 --no-pager`: inspect stdout/stderr logs
- `systemctl --user enable heartbeat.service`: creates symlink in `~/.config/systemd/user/default.target.wants/`
- `systemctl --user reset-failed heartbeat.service`: clears `start-limit-hit` counter/lock immediately
- Default start limit: 5 restarts within 10s → `start-limit-hit`

## Troubleshooting Log
1. `mkdir -p ~/.config/systemd/user/heartbeat.service` created a directory instead of a file; fixed by `rm -rf` and `nano` file creation.
2. `[User]` section typo → `journalctl` showed `Unknown section 'User'. Ignoring.`; fixed to `[Unit]`.
3. `status=203/EXEC` → script lacked execute permission after deletion/recreation; fixed with `chmod +x heartbeat.sh`.
4. 5 rapid crash restarts triggered `start-limit-hit` lock; waited past interval / used `reset-failed` then restarted.
5. `daemon.reload` typo → corrected to `daemon-reload`. `journctl` typo → `journalctl`.
6. `tail 5` (no dash) treated `5` as filename → fixed with `tail -5`.

## Verification Evidence
- `systemctl --user status heartbeat.service` → `Active: active (running)`, `Main PID` + child `sleep 30`
- `journalctl --user -u heartbeat.service -n 10 --no-pager` → `Sleep Process is Running`
- `enable` created symlink under `default.target.wants/`

## Why It Matters in DevOps
Production daemons (containers, kubelet, nginx, custom agents) are managed by systemd with auto-restart and journal logging. Knowing unit file sections, absolute paths, execute bits, rate-limiting locks, and journalctl debugging is mandatory for server triage.

## Raw Evidence
- `heartbeat.sh`
- `terminal-session.log`
- `proof.png`
