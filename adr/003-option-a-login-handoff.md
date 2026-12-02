# ADR-003: Option A Two-Compositor Login Handoff

- **Status:** Accepted (Target Architecture, subject to Phase 3 hardware spike verification)

## Context
A defining goal of Mavericks is avoiding the jarring visual disconnect between login screen, lock screen, and desktop session common on Linux. Because login transitions cross Linux user identities (`greeter` -> authenticated user), display hardware (DRM/KMS), `systemd-logind` seats, and `XDG_RUNTIME_DIR` permissions must be handled securely. Meanwhile, locking an already-running session operates within a single user identity.

## Decision
Adopt **Option A (Two Compositors with Controlled Handoff)** for login, combined with `ext-session-lock-v1` for in-session locking:
1. Greeter runs on a dedicated greeter compositor under the greeter identity.
2. A restricted PAM auth helper verifies credentials and `systemd-logind` initializes the user session.
3. Non-sensitive presentation metadata (`HandoffState` v1: wallpaper ID/hash, accent color, theme, display layout, transition style/duration) is passed to the user session. **Passwords, PAM handles, cookies, and session tokens must never appear in `HandoffState`.**
4. Greeter compositor releases DRM/KMS & seat resources; user compositor acquires them and renders the matching wallpaper as its first frame before revealing the shell.
5. In-session screen locking is strictly separated and enforced by the user compositor via `ext-session-lock-v1`.

## Alternatives
1. **Option B (Persistent System Compositor):** One long-lived privileged compositor serving both greeter and multiple user sessions. Eliminates DRM handoff, but turns the compositor into a complex multi-tenant security boundary requiring strict per-client isolation.

## Consequences
- Preserves conventional Linux privilege separation and clean `systemd-logind` integration.
- Phase 3 must include an explicit hardware spike measuring auth-to-first-frame latency, blank/modeset flash duration, input routing, suspend/resume, and monitor hotplug during handoff.

## Criteria for Reconsidering
Reconsider Option B only if the Phase 3 hardware spike demonstrates unavoidable, unacceptable modeset flashes or handoff latency across target GPUs that cannot be eliminated with Option A's matching-first-frame handoff.
