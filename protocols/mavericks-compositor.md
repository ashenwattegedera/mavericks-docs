# `mavericks-compositor` Protocol & CLI Specification

Phase 3B Smithay `0.7` proof-of-concept Wayland compositor supporting Mavericks shell overlays, `ext-session-lock-v1` isolation, floating window management, and Option A handoff continuity spikes.

## Bound Wayland Globals

| Protocol / Global | Purpose | Status in Phase 3B |
| :--- | :--- | :--- |
| `wl_compositor` / `wl_subcompositor` | Core surface commits and subsurface trees | Active |
| `wl_shm` | Software SHM buffer sharing for GTK4/Smithay clients | Active |
| `xdg_wm_base` (`xdg-shell`) | Floating toplevel windows, popups, move/resize grabs | Active |
| `zwlr_layer_shell_v1` (`wlr-layer-shell`) | `mavericks-shell` panel, dock, launcher, desktop, and OSD layers + exclusive zones | Active |
| `ext_session_lock_manager_v1` (`ext-session-lock-v1`) | `mavericks-lock` strict output/input isolation and crash-safe dark shield | Active |
| `wl_output` / `zxdg_output_manager_v1` | Output geometry, scale, and mode advertisement | Active |
| `wl_seat` / `wl_data_device_manager` | Keyboard (`xkbcommon`), pointer, focus tracking, clipboard/DnD | Active |

## Security Invariants

1. **No Unmasked Surface Leaks:** When `LockState` is `Locking`, `Locked`, or `DeadLockClient`, `Space<Window>` elements and `LayerMap` surfaces are excluded from both rendering and hit-testing.
2. **Post-Submit Lock Confirmation:** `SessionLocker::lock()` is called strictly after `backend.submit(...)` presents the locked frame.
3. **Shortcut Suppression:** `Super+1..4`, `Super+Q`, `Alt+F4`, and `Super+Escape` are suppressed while locked so keybindings never act behind or bypass `LockSurface`.

## CLI & Spike Options

- `--handoff-state <PATH>`: Load an explicit `HandoffState` v1 JSON backdrop instead of `$XDG_RUNTIME_DIR/mavericks/handoff.json`.
- `--greeter`: Run in Option A greeter compositor mode.
- `--startup <CMD>`: Spawn a Wayland client inside the nested compositor with `WAYLAND_DISPLAY` and `GDK_BACKEND=wayland`.
- `--probe-drm`: Inspect `/sys/class/drm` and `/dev/dri` for primary GPU driver and KMS node readiness, then exit.
- `--record-handoff-spike <PATH>`: Write `HandoffMetrics` (`auth_to_first_frame_ms`, `gpu_driver`, `modeset_flash_observed`, `input_routed_ok`, notes) on first frame submission.
- `--exit-after-first-frame`: Exit cleanly immediately after submitting Frame 1 for automated Option A continuity spikes.
