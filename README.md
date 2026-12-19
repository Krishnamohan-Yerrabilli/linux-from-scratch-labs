# linux-from-scratch-labs

Rebuilding Linux, networking, systemd, and container fundamentals from first principles (`FROM scratch`).  
Every folder contains the problem statement, commands used, troubleshooting log (real errors & fixes), and raw `script` terminal proof.

## Labs Index

| Day | Topic | Key Mechanics | Status |
| :--- | :--- | :--- | :--- |
| [Day 01](./day-01-processes) | Process management | `ps aux`, `grep`, `kill -9` (SIGKILL), wrong-PID recovery | Done |
| [Day 02](./day-02-logs-permissions) | Logs & permissions | `seq`, `sed -i`, `chmod 000/600/+r`, `grep \| wc -l` | Done |
| [Day 03](./day-03-find-grep) | Config hunt | `mkdir -p`, `find -name`, `grep -r --exclude`, redirection | Done |
| [Day 04](./day-04-bash-backup) | Bash automation | `$1` validation, `$(date +%F)`, quoted glob fix, `cp -r` | Done |
| [Day 05](./day-05-cron) | Cron scheduling | `$1` arguments, `crontab -e`, `2>&1`, automated logs | In Progress |
| Day 06 | systemd watchdog | Units, `daemon-reload`, `journalctl`, `203/EXEC` fix | Planned |
| Day 07 | Pipelines & tar | `cut`, `sort`, `uniq -c`, `grep -v`, `tar -czf/-tzf/-xzf` | Planned |
| Day 08 | Networking & ports | `ip -br a`, `ss -tulnp`, `127.0.0.1` vs `0.0.0.0`, `curl -v` | Planned |
| Day 09 | Inodes & links | Sparse files, hard vs soft links, `ls -li`, `truncate -s 0` | Planned |

## Environment
- OS: Linux (Arch-based, zsh)
- Tools: Bash, systemd, cron, iproute2, curl, tar, git, `script`
