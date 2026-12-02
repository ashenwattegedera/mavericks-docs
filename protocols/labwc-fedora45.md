# Nested `labwc` Protocol Report — Fedora 45

- **Status:** `probed`
- **Probed At (UTC):** `2026-12-02T04:26:00.836124+00:00`
- **Target OS:** Fedora release 45 (Forty Five)
- **Installed Compositor:** `labwc 0.20.2 (+xwayland +nls +rsvg +libsfdo) wlroots-0.20.2`
- **Nested Display:** `wayland-1`

## Protocol Capabilities

| Protocol | Phase 1 Tier | Available | Advertised Version | Functional Test | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `zwlr_layer_shell_v1` | Required | yes | 4 | pass | Top panel and floating dock |
| `wl_output` | Required | yes | 4 | pass | Monitor discovery |
| `xdg_wm_base` | Required | yes | 6 | pass | Normal application windows |
| `ext_session_lock_manager_v1` | Optional | yes | 1 | pending | Lock-screen experiments |
| `zwlr_foreign_toplevel_manager_v1` | Optional | yes | 3 | pending | Window focus and dock tracking |
