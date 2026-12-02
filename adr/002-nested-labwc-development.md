# ADR-002: Nested labwc as Initial Shell Development Environment

- **Status:** Accepted

## Context
The Fedora 45 host runs GNOME Shell / Mutter on Wayland, which does not implement `zwlr_layer_shell_v1`. Testing top panels and bottom floating docks requires a compositor supporting `wlr-layer-shell` and floating window semantics matching Mavericks' floating-first design.

## Decision
Use `labwc` running nested inside the host GNOME Wayland session as the Phase 1–2 shell laboratory, automated via repeatable launch and protocol-probing scripts (`mavericks-shell/lab/scripts/`). Probe advertised Wayland globals at runtime rather than assuming protocol availability across releases.

## Alternatives
1. **Sway:** Tiling-first WM does not match Mavericks' floating-first macOS-inspired window model.
2. **Dedicated TTY / bare-metal session only:** Forces logging out of the development desktop on every iteration.

## Consequences
- Fast nested test loop without leaving the host GNOME session.
- Shell scripts must isolate the nested `WAYLAND_DISPLAY` socket so shell binaries never accidentally attach to host GNOME.
- `labwc` protocol support must be recorded per version (`protocols/labwc-fedora45.{md,json}`).

## Criteria for Reconsidering
Reconsider if `labwc` on Fedora 45 lacks required `zwlr_layer_shell_v1` behavior or exhibits nested rendering bugs that impede Phase 1–2 development.
