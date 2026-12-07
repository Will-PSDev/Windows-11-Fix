# Windows 11 / Server 2025 Fix Script: Roadmap

## Implemented
- [x] Move taskbar alignment to the left (`TaskbarAl` = 0)
- [x] Disable Bing / web results in search (`DisableSearchBoxSuggestions` = 1)
- [x] Install Chrome

## In Progress
- [ ] Disable Edge nags (`Disable-EdgeNags`)
  - [ ] Test on Windows 11
  - [ ] Test on Server 2025
  - [ ] Verify policies in `edge://policy`

## Planned: Next Up
- [ ] Unpin Edge from the taskbar (layout XML vs. resetting `Taskband`)
- [ ] Set Chrome as default browser
  - Options: default associations XML via policy, `DISM /Import-DefaultAppAssociations`, or SetUserFTA
  - Open question: workgroup vs. domain-joined machines

## Planned: Stretch Goals
- [ ] Audit installed apps and disable unessential startup items (denylist + confirmation prompt)
- [ ] Stop Teams and similar apps from auto-launching
- [ ] "Classic Tools" shortcuts folder (`ncpa.cpl`, `lusrmgr.msc`, `netplwiz`, Device Manager)
- [ ] Install outlook or other mail application
- [ ] set mail default to outlook
- [ ] Windows privacy fixes
- [ ] Debloat the OS

## Script Design Goals
- [ ] OS detection (Windows 11 vs. Server 2025) to gate tweaks
- [ ] Safe to rerun (idempotent), since feature updates can revert tweaks

## Open Questions / Notes
- Verify whether the taskbar alignment tweak applies on Server 2025
- Confirm winget availability on Server 2025 (fallback: Google enterprise MSI)
- `lusrmgr.msc` is unavailable on Windows Home

## Possible Features
- [ ] Split machine-level (HKLM) and per-user (HKCU) functions
- [ ] Toggleable, modular functions with `-WhatIf` support
- [ ] Logging of every change
- [ ] Restore point before changes
