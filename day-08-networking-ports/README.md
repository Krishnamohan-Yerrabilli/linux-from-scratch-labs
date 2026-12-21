# Day 08 — Networking, Ports & TCP Handshake

## Problem
A local web server on port 8080 is unreachable. Verify interfaces, listening sockets, PID ownership, HTTP handshake, and kill the process cleanly. Then bind publicly to confirm LAN reachability.

## Key Mechanics
- `ip -br a`: shows loopback `lo` (`127.0.0.1`) vs Wi-Fi `wlp9s0` (`192.168.4.127`).
- `ss -tulnp`: `-t` TCP, `-u` UDP, `-l` listening, `-n` numeric, `-p` process/PID.
- `127.0.0.1:8080`: loopback only; `0.0.0.0:8000`: all interfaces (LAN reachable).
- `curl -v`: shows TCP handshake + HTTP response (`200 OK`, `Connection refused`).
- `Send-Q 5` on LISTEN socket = backlog queue limit.

## Troubleshooting Log
1. First ran `python3 http.server ...` without `-m` and without `&`; process never bound properly. Fixed to `python3 -m http.server 8080 --bind 127.0.0.1 > connection_status.log 2>&1 &`.
2. Verified `ss -tulnp | grep 8080` showed `127.0.0.1:8080 LISTEN` with `pid=81286, fd=3`.
3. `curl -v 127.0.0.1:8080` returned `200 OK` and `<h1>Server Is Live</h1>`.
4. Killed PID `81286`, then ran default `python3 -m http.server` (`0.0.0.0:8000`) and hit from another LAN device `192.168.4.112`, logging `200`, `304`, and `404 favicon.ico`.

## Why It Matters in DevOps
Containers and kubelets expose services via IP:port binding. Misbinding to `127.0.0.1` makes a service unreachable from other pods; binding `0.0.0.0` exposes it. `ss` and `curl -v` are first-response diagnostics.

## Raw Evidence
- `index.html`
- `connection_status.log`
- `terimnal-session.log` *(rename to `terminal-session.log`)*
- `proof.png`
