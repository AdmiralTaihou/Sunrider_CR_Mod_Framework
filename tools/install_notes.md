# Install notes

- Target: retail Sunrider 4 **1.2.0.6** (Steam).
- Requires UndertaleModCli under `tools/UTMT_CLI/` (not shipped — see README.md).
- `install.ps1` always restores from `backup.win` then re-applies, so re-runs do not stack patches.
- Content lands in `%LOCALAPPDATA%\Sunrider_4_The_Captains_Return\Mods\`.
