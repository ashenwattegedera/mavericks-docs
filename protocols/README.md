# Wayland Protocol Capability Matrix & Contracts

## Capability Tiers for `labwc` and `mavericks-compositor`

| Protocol | Phase 1 Importance | Purpose |
| :--- | :--- | :--- |
| `zwlr_layer_shell_v1` | **Required** | Top panel, floating dock, desktop & overlay surfaces |
| `wl_output` | **Required** | Monitor discovery, scale factors, geometry |
| `xdg_wm_base` | **Required** | Normal floating application windows & `test-app` |
| `ext_session_lock_manager_v1` | **Optional (Phase 1)** | Secure session locking in Phase 2/3 |
| `zwlr_foreign_toplevel_manager_v1` | **Optional (Phase 1)** | Active window title, running app indicators, window focus |

Do not assume protocol presence or versions across compositor releases. Run `mavericks-shell/lab/scripts/probe-protocols.sh` against the **nested** `labwc` socket (never the host GNOME socket) to update `labwc-fedora45.md` and `labwc-fedora45.json`.

## `HandoffState` Contract (Option A)

Defined in `mavericks-core/crates/mavericks-ipc` (`HANDOFF_SCHEMA_VERSION = 1`).
Carries **only** non-sensitive presentation metadata (`wallpaper_id`, `wallpaper_hash`, `accent_color`, `theme`, `display_layout`, `transition_style`, `transition_duration_ms`). Never store passwords, PAM credentials, session cookies, or tokens.
