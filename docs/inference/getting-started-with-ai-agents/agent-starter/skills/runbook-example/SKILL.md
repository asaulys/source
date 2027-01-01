---
name: runbook-example
description: Check free disk space on this Windows PC and explain what to do about a low drive. Use when asked about disk space, a full drive, or "low disk space" warnings.
---

# Disk-space check

Report free space on local drives. This runbook only reads. Never delete, move or
compress anything as part of it.

## Steps

1. Run this in PowerShell:

   ```powershell
   Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" |
       Select-Object DeviceID,
           @{ Name = 'SizeGB'; Expression = { [math]::Round($_.Size / 1GB, 1) } },
           @{ Name = 'FreeGB'; Expression = { [math]::Round($_.FreeSpace / 1GB, 1) } },
           @{ Name = 'FreePercent'; Expression = { if ($_.Size) { [math]::Round($_.FreeSpace * 100 / $_.Size, 1) } else { 'unknown' } } }
   ```

2. Sort each drive into one group:
   - **OK:** 15% free or more
   - **Low:** under 15%
   - **Urgent:** under 5%
   - **Unknown:** the drive reports no size

3. For each low or urgent drive, offer to find its largest folders. Ask first,
   because that can take several minutes.

## Report

Show the real output, then one line for each drive: its letter, free space, group,
and the next step you suggest. Leave the decision to the user.

## Escalate

Stop and tell the user if:

- a drive is Urgent and holds Windows
- a drive is Unknown
- the command fails (include the exact error)

---

**To make your own:** copy this folder, rename it, and change `name` to match the
folder. Rewrite `description` so it says when to use the skill, because that's what
the agent reads when it decides. Then replace the steps with one of your runbooks.
