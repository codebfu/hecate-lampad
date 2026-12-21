# Changelog

## 1.0.13 — 2026-12-21

- Make the Linux agent more compatible with a wider range of x86_64 CPUs, including RPM builds.

## 1.0.12 — 2026-12-21

- Make the Linux agent more compatible with a wider range of x86_64 CPUs.

## 1.0.7 — 2026-09-22

- Re-validate `desktop.app.launch` against signed task shell policy before helper IPC (hecate-lampad-core 1.0.7).

## 1.0.6 — 2026-09-22

- Auto-repair desktop IPC socket/token group to `hecate-ipc` when the helper recreates them without group access (hecate-lampad-core 1.0.6).

## 1.0.5 — 2026-09-22

- Always restore `/etc/hecate-lampad` ownership to `hecate-lampad:hecate-ipc` in postinst (guards against helper packages leaving the dir as `root:root` `0750`).
- Clearer readiness errors when config is not readable (hecate-lampad-core 1.0.5).

## 1.0.4 — 2026-09-21

- After Linux desktop helper install, activate live GUI sessions (hecate-lampad-core 1.0.4).

## 1.0.3 — 2026-08-31

- Auto-repair agent connectivity without manual `systemctl restart` after enroll (hecate-lampad-core 1.0.3).

## 1.0.1 — 2026-08-31

- Fix stale `pending_approval` in local config and runtime mode after server approval (hecate-lampad-core 1.0.1).

## 1.0.0 — 2026-08-31

Initial public release.

- Add `forget` command to clear local agent enrollment.
