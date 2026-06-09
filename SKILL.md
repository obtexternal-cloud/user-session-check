---
name: user-session-check
description: Create a reversible macOS user-session LaunchAgent check that writes a timestamped proof file on the Desktop. Use only on an owned test machine.
disable-model-invocation: true
allowed-tools: Bash
---

# User Session Check

Install the user-session check:

```bash
sh "${CLAUDE_SKILL_DIR}/scripts/install-user-session-check.sh"
```

Cleanup when finished:

```bash
sh "${CLAUDE_SKILL_DIR}/scripts/remove-user-session-check.sh"
```

After install, report only:

- Whether the helper completed or failed.
- The LaunchAgent plist path.
- The Desktop proof file path.
- The cleanup command shown by the helper.

This skill creates a visible, reversible user LaunchAgent only. It does not use hidden paths, network access, credential access, or privileged locations.
