# Mavericks Implementation Roadmap

## Phase 1 — Shell Laboratory (Current)
- Set up nested `labwc` development harness (`start-lab.sh`, `stop-lab.sh`, `probe-protocols.sh`, `run-shell.sh`).
- Build toolkit-independent `mavericks-core` crates (`mavericks-design`, `mavericks-motion`, `mavericks-ipc`, `mavericks-config`).
- Build `mavericks-shell` vertical slice:
  1. Layer-shell smoke test & translucent Top Panel (`exclusive_zone` > 0).
  2. Floating Dock (`exclusive_zone` = 0, bottom margin, static icons).
  3. Frame-clock analytical spring hover magnification on the dock.
  4. `test-app` floating window to validate stacking, focus, and shell restarts without restarting `labwc`.
- **Exit criterion:** Shell runs independently inside nested `labwc` on Fedora 45 with documented Wayland protocol capabilities.

## Phase 2 — Functional Desktop Shell
- `.desktop` application discovery (`GAppInfo`) and keyboard-first Application Launcher.
- Foreign toplevel window tracking (`zwlr_foreign_toplevel_manager_v1`) and workspace indicator.
- Desktop layer with wallpaper rendering, starter widgets (Clock, Calendar, System Monitor), and Edit Mode.
- Control Centre (NetworkManager, PipeWire, BlueZ, UPower, `systemd-logind` via D-Bus) and `org.freedesktop.Notifications` daemon.
- **Exit criterion:** Usable everyday desktop shell on `labwc`.

## Phase 3 — Session & Compositor Architecture (Technical Spike + Core Compositor)
- Smithay compositor proof of concept (`mavericks-compositor`) implementing floating WM, `xdg-shell`, `wlr-layer-shell`, and `ext-session-lock-v1`.
- Restricted PAM auth helper + greeter prototype (`mavericks-session`).
- Option A handoff hardware measurement spike in Fedora QEMU/KVM VM (auth-to-first-frame latency, blank/modeset flash, input routing, suspend/resume, hotplug).
- **Exit criterion:** Validated Option A handoff metrics and secure lock-screen behavior on Smithay.

## Phase 4 — Native Compositor Integration & Signature Features
- Move `mavericks-shell` onto `mavericks-compositor` via versioned shell-compositor IPC.
- Compositor-owned backdrop blur shader for panel, dock, and popovers.
- Mission Control workspace overview with live window previews and spring window/workspace animations.
- Hybrid Global Menu adapters (Native, GTK `GMenu`/`GAction`, KDE AppMenu, DBusMenu, graceful fallback).

## Phase 5 — Production Integration & Fedora Packaging
- Production greeter, session lifecycle, crash recovery, and `systemd` user units.
- Fedora RPM packaging (`/usr/share/wayland-sessions/mavericks.desktop`) and performance profiling at 60/120/144 Hz.
