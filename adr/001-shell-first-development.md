# ADR-001: Shell-First Development

- **Status:** Accepted

## Context
Mavericks requires both a custom Wayland compositor (Smithay) for unified animations, blur, and session transitions, and a GTK4/libadwaita desktop shell (top panel, floating dock, desktop widgets, Control Centre, launcher). Building a full production Wayland compositor before validating the desktop UI risks spending months on display/WM plumbing before confirming the shell interaction model feels right.

## Decision
Develop and validate `mavericks-shell` first against an existing Wayland layer-shell compositor, while keeping the shell strictly decoupled from compositor internals via explicit Wayland protocols and versioned IPC contracts (`mavericks-ipc`). Develop `mavericks-compositor` afterward against those established contracts.

## Alternatives
1. **Compositor-first:** Build Smithay WM, input, DRM/KMS, and rendering before any shell UI. Delayed visual iteration and higher upfront risk.
2. **Simultaneous shell + compositor:** Splits focus across two complex subsystems in Sprint 1.

## Consequences
- Rapid visual and interaction iteration on panel, dock, spring physics, and layout in Phase 1–2.
- Compositor-specific effects (backdrop blur, window/workspace spring transitions) are deferred to Phase 4 behind clean interfaces.

## Criteria for Reconsidering
Reconsider only if an existing layer-shell compositor blocks core Phase 1–2 shell prototyping (e.g., severe protocol or input bugs that prevent panel/dock validation).
