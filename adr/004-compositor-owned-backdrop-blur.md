# ADR-004: Compositor-Owned Backdrop Blur

- **Status:** Accepted

## Context
Mavericks' macOS-inspired top panel, floating dock, popovers, and Control Centre use translucent surfaces with backdrop blur. GTK4 CSS alone cannot sample and blur pixels rendered behind an independent Wayland surface.

## Decision
Separate translucency from backdrop blur across phases:
1. **Phase 1–2 (`labwc`):** Implement translucent RGBA surface styling, subtle hairline borders, and shadows in `mavericks-design` CSS without attempting fake GTK-side blur.
2. **Phase 4 (`mavericks-compositor`):** Expose blur and corner-radius policy per shell surface via `mavericks-ipc` (`ShellSurfacePolicy` / `BackdropEffect`) and implement GPU backdrop sampling and downsampled blur shaders inside the Smithay compositor, with a no-blur fallback for low-power hardware and reduced-transparency preferences.

## Alternatives
1. **GTK-only solid/opaque surfaces:** Loses the intended visual identity.
2. **Compositor-specific wlroots hacks early:** Ties the shell to non-portable compositor patches before Smithay is built.

## Consequences
- Zero wasted effort on throwaway blur hacks during Phase 1–2.
- Compositor blur budget must be optimized (damage-region culling, downsampled intermediate textures, cached background passes).

## Criteria for Reconsidering
Reconsider only if an upstream Wayland backdrop-blur protocol reaches universal adoption across wlroots/Smithay before Phase 4, in which case `mavericks-compositor` can implement that standard protocol directly.
