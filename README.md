# mavericks-docs

Project-wide architecture, Architecture Decision Records (ADRs), design specifications, Wayland protocol capability matrices, and roadmap for the **Mavericks** Linux Desktop Environment.

## Repository Topology

The `Mavericks/` workspace root is a plain directory containing independent sibling Git repositories:

| Repository | Purpose | Status |
| :--- | :--- | :--- |
| `mavericks-docs` | Project-wide architecture, ADRs, roadmap, design & protocol specs | Active (Phase 1) |
| `mavericks-core` | Toolkit-independent shared Rust libraries (`design`, `motion`, `ipc`, `config`) | Active (Phase 1) |
| `mavericks-shell` | GTK4/libadwaita Wayland shell and nested `labwc` development laboratory | Active (Phase 1) |
| `mavericks-session` | Greeter, lock screen (`ext-session-lock-v1`), PAM auth helper, Option A broker | Planned (Phase 2/3) |
| `mavericks-compositor` | Smithay Wayland compositor, floating WM, backdrop blur, window animations | Planned (Phase 3) |
| `mavericks-packaging` | Fedora RPM specs, session entries, and QEMU/KVM boot tests | Planned (Phase 5) |

## Contents

- [ARCHITECTURE.md](./ARCHITECTURE.md) — Core boundaries, Option A login handoff model, and workspace conventions.
- [ROADMAP.md](./ROADMAP.md) — 5-phase implementation roadmap and Sprint 1 acceptance criteria.
- [CONTRIBUTING.md](./CONTRIBUTING.md) — Branching model (`main`/`develop`), atomic commits, and Pull Request workflow.
- [design/TOKENS.md](./design/TOKENS.md) — Design tokens, translucent surface style, and spring motion presets.
- [adr/](./adr/) — Architecture Decision Records (`001` through `005`).
- [protocols/](./protocols/) — Capability-based Wayland protocol matrix and `labwc` probe reports.

## Validation

```bash
./scripts/validate-docs.sh
```
