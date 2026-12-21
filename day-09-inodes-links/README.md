# Day 09 — Inodes, Hard Links, Symlinks & Sparse Files

## Problem
Disk space reports odd behavior: a file shows 20MB logical size but uses 0 physical blocks, and deleting a filename doesn't free data immediately. Diagnose filesystem vs inode usage, prove inode/link mechanics, handle dangling symlinks, and truncate a live file without deleting its inode.

## Key Mechanics
- `truncate -s 20M bloated.log`: creates a **sparse file** — inode size is 20M, physical disk blocks allocated = 0.
- `ls -lh`: reads inode metadata (logical size); `du -sh`: reads allocated physical blocks.
- `df -h`: filesystem-level block usage; `df -i`: inode table usage (on XFS dynamic inodes, it shows 0).
- `ln bloated.log hard_link.log`: second directory entry pointing to same inode; link count becomes 2.
- `ln -s bloated.log soft_link.log`: new inode containing path string `"bloated.log"`; link count unchanged.
- `rm bloated.log`: removes directory entry, decrements link count (2 → 1). Hard link keeps data alive; soft link dangles (`No such file or directory`).
- `ln -sfn target linkname`: force-update an existing symlink atomically (common for `current` release pointers).
- `truncate -s 0 file`: zeroes file size while preserving inode and open file descriptors (safe log clearing).

## Troubleshooting Log
1. `df-i`, `df -sh`, `du -h pwd`, `du -sh ^`, `ln -l` → invalid options/paths; corrected to `df -i`, `du -sh`, `ln -s`.
2. Tested hard link (`hard_link.log`) and soft link (`soft_link.log`), deleted original `bloated.log`: hard link retained 20M, soft link returned `No such file or directory`.
3. Tested atomic symlink repoint (`ln -sfn bloated1.log bloatedv1.log`) and updated `bloated1.log` from v1 → v2; reading through symlink showed v2 immediately (release-switch pattern).
4. Typo `hardlink.log` vs `hard_link.log` created a separate 0-byte file; then ran `truncate -s 0 hard_link.log` to clear the real 20M hard link.

## Why It Matters in DevOps
- "No space left on device" happens from **block exhaustion** or **inode exhaustion**.
- Deleting an open log file doesn't free space until the process closes the fd—use `truncate -s 0`.
- Symlink flip (`current -> v2`) is how deployments switch release directories without downtime.

## Raw Evidence
- `terminal-session.log`
- `proof.png`
