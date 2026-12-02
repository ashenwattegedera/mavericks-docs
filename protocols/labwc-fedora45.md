# Nested `labwc` Protocol Report — Fedora 45

- **Status:** `unprobed` (run `make probe` inside a running nested `labwc` session to populate live results)
- **Target OS:** Fedora Linux 45
- **Installed Compositor:** `labwc` (verify via `probe-protocols.sh`)

## Protocol Capabilities

| Protocol | Phase 1 Tier | Available | Advertised Version | Functional Test | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `zwlr_layer_shell_v1` | Required | pending | - | pending | Top panel and floating dock |
| `wl_output` | Required | pending | - | pending | Monitor discovery |
| `xdg_wm_base` | Required | pending | - | pending | Normal application windows |
| `ext_session_lock_manager_v1` | Optional | pending | - | pending | Lock-screen experiments |
| `zwlr_foreign_toplevel_manager_v1` | Optional | pending | - | pending | Window focus and dock tracking |
