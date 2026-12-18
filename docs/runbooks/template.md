# Runbook: Task in the imperative ("Restore the router configuration")

- Applies to: host or service, version
- Last tested: YYYY-MM-DD (run it for real, not just read it)
- Duration: about N minutes
- Risk: Low | Medium | High (what breaks if it goes wrong)

## When to use

The symptom, alert or planned event that triggers this runbook.

## Prerequisites

- Access: how to reach the host (Tailscale, local cable).
- Tools and secrets: which files under `secrets/` and which key decrypts them.
- Backup taken before starting: where it is.

## Steps

1. Command or action, with its expected output.

   ```sh
   command --flag
   ```

2. Next step. One action per step.

## Check

How to prove it worked: commands, expected values, what the user sees.

## Rollback

How to return to the previous state if a step fails, and from which step.

## Notes

Pitfalls met during real runs. Link the postmortem if one exists.
