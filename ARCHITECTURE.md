# Mavericks Desktop Environment — Architecture

## 1. Vision & Scope

Mavericks is a Rust-native, Wayland-first Linux Desktop Environment built for Fedora with a macOS-inspired visual language (translucent top panel, floating dock, desktop widgets, Control Centre, Mission Control, spring animations, and unified login/lock/desktop transitions) while leveraging the existing GTK4/libadwaita application ecosystem.

## 2. Four Protected Architectural Boundaries

1. **Shell (`mavericks-shell`)** — Owns the user-facing desktop experience: top panel, floating dock, desktop widgets, launcher, Control Centre, notifications, and overview UI. Communicates with the compositor through versioned IPC/Wayland interfaces so `labwc` can be swapped for `mavericks-compositor` without rewriting shell UI.
2. **Compositor (`mavericks-compositor`)** — Owns the physical/virtual display, input devices, window management, workspace state, backdrop blur shaders, window/workspace animations, and secure session locking (`ext-session-lock-v1`).
3. **Session Manager (`mavericks-session`)** — Owns identity transitions, PAM authentication, `systemd-logind` session coordination, and Option A greeter-to-desktop handoff. PAM credentials never touch GTK UI processes directly.
4. **Integration Services** — Owns system and application compatibility (`NetworkManager`, `PipeWire`, `BlueZ`, `UPower`, `Polkit`, `XDG Desktop Portals`, and hybrid global menu adapters).

## 3. Toolkit-Independent Core (`mavericks-core`)

Shared libraries in `mavericks-core` MUST remain strictly independent of GTK, GLib, and libadwaita:

| Crate | Purpose | GTK Dependency? |
| :--- | :--- | :--- |
| `mavericks-design` | Design tokens (radii, spacing, colors, metrics) and base CSS generator | No |
| `mavericks-motion` | Frame-rate-independent analytical spring physics solver & presets | No |
| `mavericks-ipc` | Transport-agnostic data contracts (`HandoffState`, compositor control, menu model) | No |
| `mavericks-config` | Typed configuration schema and TOML serialization | No |

During early multi-repo development, sibling repositories reference `mavericks-core` via relative Cargo path dependencies (`../mavericks-core/crates/...`), enforced by the root `bootstrap.sh` harness.

## 4. Login Handoff & Session Locking (Option A)

Mavericks separates **login handoff** (crossing Linux user identities) from **session locking** (protecting an active session):

- **Login Handoff (Option A — Two Compositors with Controlled Handoff):**
  1. Greeter compositor owns the display and renders the greeter UI.
  2. Restricted auth service verifies credentials via PAM; `systemd-logind` starts the user session.
  3. Non-sensitive presentation metadata (`HandoffState` v1: `wallpaper_id`, `wallpaper_hash`, `accent_color`, `theme`, `display_layout`, `transition_style`, `transition_duration_ms`) is passed to the user session. **Passwords, PAM handles, cookies, and auth tokens are strictly forbidden in `HandoffState`.**
  4. Greeter compositor releases DRM/KMS & seat resources; user compositor acquires them and presents the matching wallpaper as its first frame before transitioning into the desktop shell.
- **Session Locking (`ext-session-lock-v1`):**
  - Enforced by the running user compositor. Normal desktop surfaces remain hidden until authentication succeeds; a crashed lock client must never unlock the session.

## 5. Phase 2 Shell Subsystems (`mavericks-shell`)

- **Window Tracker (`window-tracker`):** Background `zwlr_foreign_toplevel_manager_v1` Wayland client emitting `WindowInfo` snapshots to `panel` (live active app title) and `dock` (running indicators, dynamic unpinned app entries, and click-to-focus activation), gracefully degrading if the protocol is absent.
- **Spotlight Launcher (`launcher`):** `Layer::Overlay` (`KeyboardMode::Exclusive`) keyboard-first search surface backed by `GAppInfo` discovery and toggled via `dev.mavericks.Shell` `toggle-launcher` action (`Alt+Space` in nested `labwc` or panel search trigger).
- **Desktop Widgets & Edit Mode (`desktop`):** `Layer::Background` wallpaper surface supporting gradient tokens plus optional `wallpaper_path` images, hosting modular `DesktopWidget` cards (`Clock`, `Calendar`, `SystemMonitor`) with a live Edit Mode (`toggle-edit-mode`) for toggling and reordering widgets.
- **Control Centre (`control-centre`):** `Layer::Overlay` Quick Settings surface backed by a dedicated background `zbus` / PipeWire (`wpctl`) worker thread integrating NetworkManager (Wi-Fi), BlueZ (Bluetooth), UPower (Battery), PipeWire audio, `systemd-logind` (Lock/Suspend), and Do Not Disturb without blocking GTK.
- **Notifications (`notifications`):** Session D-Bus `org.freedesktop.Notifications` server (falling back cleanly to `dev.mavericks.Notifications` when nested inside host GNOME), driving an auto-dismissing toast overlay and chronological Notification Centre drawer with unread badge sync.
- **Multi-Monitor Lifecycle (`shell-runtime`):** Subscribes to `gdk::Display::monitors()` (`items-changed`) to dynamically create, bind (`LayerShell::set_monitor`), and tear down per-output `desktop` and `panel` surfaces across monitor hotplugging.

## 6. Session & Authentication Boundaries (`mavericks-session`)

- **Privilege-Separated PAM Helper (`mavericks-auth`):** Only the `mavericks-auth` helper binary links `libpam`; GTK UI binaries (`mavericks-lock`, `mavericks-greeter`) never link `libpam` and communicate over piped `stdin`/`stdout` JSON (`AuthRequest` / `AuthResponse`) restricted to an allowlist of PAM services (`system-auth`, `login`, `password-auth`).
- **Session Lifecycle Broker (`mavericks-session-broker`):** Enforces `DesktopState` transitions (blocking direct `Login -> Desktop` or `Locked -> Desktop` jumps) and reads/writes presentation-only `HandoffState` v1 (`0600` in `$XDG_RUNTIME_DIR/mavericks/handoff.json`).
- **Lock Screen (`mavericks-lock`):** Uses `ext-session-lock-v1` via `gtk4-session-lock` with unrealized per-monitor lock surfaces, spring shake feedback on failed auth, and compositor-enforced unlocking only after PAM verification succeeds.
- **Login Greeter (`mavericks-greeter`):** Shares the same wallpaper, clock, and design tokens as `mavericks-lock`, writes `HandoffState` v1 on sign-in, and exits cleanly so the Option A user compositor can acquire the display.

## 7. Smithay Compositor (`mavericks-compositor`)

- **Toolkit-Free Policy Separation (`mavericks-wm`):** Houses `FloatingPolicy` (centered + cascaded window placement and panel exclusive-zone clamping), `WorkspaceManager` (fixed 4-workspace tracking and visibility/raising), and `OptionABackdrop` (`HandoffState` v1 validation and `DesignTokens::dark().colors.desktop_bg_start` `#0f172a` fallback) without Smithay, Wayland, or GL dependencies.
- **Smithay `0.7` Compositor Core (`mavericks-compositor`):** Provides `xdg-shell` floating window management with interactive move/resize grabs, `wlr-layer-shell` arrangement and exclusive zones for `mavericks-shell` surfaces, and a nested `winit` + EGL/GLES rendering loop with `calloop`.
- **Strict `ext-session-lock-v1` Security Isolation:** While `LockState` is `Locking`, `Locked`, or `DeadLockClient`, the renderer draws exclusively the active `LockSurface` (or a solid `#0f172a` fallback if the lock client crashes before unlocking), never renders `Space` windows or `LayerMap` surfaces, routes pointer/keyboard input solely to `LockSurface` (disabling WM keybindings), and confirms `locker.lock()` only after the locked frame is submitted.
- **Option A Continuity & Hardware Spike Harness:** Consumes `HandoffState` v1 (`--handoff-state` or `HandoffStore`) so frame 1 clears with the matching backdrop color, exposes `--probe-drm` sysfs/KMS readiness checks, and records `HandoffMetrics` via `--record-handoff-spike` / `--exit-after-first-frame`.
