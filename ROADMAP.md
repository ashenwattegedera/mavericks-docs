# Mavericks Implementation Roadmap

## Phase 1 — Shell Laboratory (Polishing / Ready for Phase 2)
- [x] Set up nested `labwc` development harness (`start-lab.sh`, `stop-lab.sh`, `probe-protocols.sh`, `run-shell.sh`).
- [x] Probe live Fedora 45 `labwc 0.20.2` Wayland globals (`zwlr_layer_shell_v1` v4, `wl_output` v4, `xdg_wm_base` v6, `ext_session_lock_manager_v1` v1, `zwlr_foreign_toplevel_manager_v1` v3).
- [x] Build toolkit-independent `mavericks-core` crates (`mavericks-design`, `mavericks-motion`, `mavericks-ipc`, `mavericks-config`).
- [x] Build `mavericks-shell` vertical slice:
  1. Layer-shell smoke test & translucent Top Panel (`exclusive_zone` > 0).
  2. Floating Dock (`exclusive_zone` = 0, bottom margin).
  3. Frame-clock analytical spring hover magnification with pointer-distance neighbor falloff.
  4. `Layer::Background` desktop wallpaper surface underneath panel and dock.
  5. `test-app` floating window validating stacking, focus, and shell restarts without restarting `labwc`.
- **Exit criterion:** Shell runs independently inside nested `labwc` on Fedora 45 with documented Wayland protocol capabilities.

## Phase 2 — Functional Desktop Shell

### Phase 2A — Interactive Shell (Complete)
- [x] `.desktop` application discovery (`GAppInfo`) and keyboard-first Spotlight Application Launcher (`Layer::Overlay`, `Alt+Space`).
- [x] Foreign toplevel window tracking (`zwlr_foreign_toplevel_manager_v1`) wired into live Top Panel focus title and Dock running indicators / click-to-focus.
- [x] Desktop layer with optional `wallpaper_path` image support, starter widgets (`Clock`, `Calendar`, `SystemMonitor`), and Desktop Edit Mode.
- [x] Typed `MavericksConfig` TOML loading (`$XDG_CONFIG_HOME/mavericks/config.toml`) and Phase 2 `mavericks-ipc` system/notification contracts.

### Phase 2B — System Services, Control Centre & Notifications (Implemented / PR Open)
- [x] Control Centre overlay wired via background `zbus` + PipeWire (`wpctl`) service to NetworkManager, PipeWire, BlueZ, UPower, `systemd-logind`, and Do Not Disturb.
- [x] `org.freedesktop.Notifications` D-Bus daemon (with nested `dev.mavericks.Notifications` fallback), auto-dismissing toast overlay, and Notification Centre drawer.
- [x] Multi-monitor output discovery (`gdk::Display::monitors()`) and dynamic per-output desktop/panel placement on hotplug.
- **Exit criterion:** Usable everyday desktop shell on `labwc`.

## Phase 3 — Session & Compositor Architecture

### Phase 3A — Session, PAM Auth, Lock Screen & Greeter (`mavericks-session`, Implemented / PR Open)
- [x] Privilege-separated `libpam` authentication helper (`mavericks-auth`) and subprocess client (`stdin`/`stdout` JSON; zero `libpam` linkage in GTK binaries).
- [x] Explicit `DesktopState` security state machine and Option A `HandoffState` v1 store (`mavericks-session-broker`).
- [x] Secure `ext-session-lock-v1` GTK4 lock screen (`mavericks-lock`) with per-monitor surfaces and spring shake feedback.
- [x] Login greeter UI (`mavericks-greeter`) sharing lock/shell visual tokens and writing presentation-only `HandoffState`.

### Phase 3B — Smithay Compositor & Option A Hardware Spike (`mavericks-compositor`, Implemented / PR Open)
- [x] Smithay `0.7` compositor proof of concept (`mavericks-compositor`) implementing floating WM (`mavericks-wm`), `xdg-shell`, `wlr-layer-shell`, and strict `ext-session-lock-v1` isolation.
- [x] Option A frame-1 backdrop continuity (`OptionABackdrop` via `HandoffState` v1), `--probe-drm` sysfs/KMS readiness probe, and `--record-handoff-spike` `HandoffMetrics` harness (`scripts/run-option-a-spike.sh`).
- **Exit criterion:** Validated Option A handoff metrics and secure lock-screen behavior on Smithay.

## Phase 4 — Native Compositor Integration & Signature Features (Next)
- Move `mavericks-shell` onto `mavericks-compositor` via versioned shell-compositor IPC.
- Compositor-owned backdrop blur shader for panel, dock, and popovers.
- Mission Control workspace overview with live window previews and spring window/workspace animations.
- Hybrid Global Menu adapters (Native, GTK `GMenu`/`GAction`, KDE AppMenu, DBusMenu, graceful fallback).

## Phase 5 — Production Integration & Fedora Packaging
- Production greeter, session lifecycle, crash recovery, and `systemd` user units.
- Fedora RPM packaging (`/usr/share/wayland-sessions/mavericks.desktop`) and performance profiling at 60/120/144 Hz.
