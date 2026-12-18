# YYYY-MM-DD: Short description of the impact ("No DNS for 40 minutes")

- Status: Draft | Final
- Severity: SEV1 (everything down) | SEV2 (one service down) | SEV3 (degraded)
- Duration: from first impact to full recovery
- Detected by: alert | user | by chance

Blameless: describe systems and decisions, not people.

## Summary

Two or three sentences: what broke, for whom, for how long, how it was fixed.

## Impact

Who or what was affected, with numbers where possible (minutes, requests,
data lost). Note any missed SLO.

## Timeline

All times in UTC.

| Time | Event |
|---|---|
| HH:MM | Trigger (change, failure, external event) |
| HH:MM | Detection |
| HH:MM | Mitigation |
| HH:MM | Full recovery |

## Root cause

The chain of causes, not only the last one. Ask "why" until the answer is
something that can be changed.

## What went well

## What went wrong

## Where we got lucky

## Actions

| Action | Type | Status |
|---|---|---|
| What changes so it cannot happen again, or is caught sooner | Prevent / Detect / Mitigate | Todo / Done (commit or ADR link) |
