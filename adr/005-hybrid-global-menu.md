# ADR-005: Hybrid Global Menu Architecture

- **Status:** Accepted

## Context
Mavericks' top panel aims for a macOS-style active application menu bar, while running existing GTK4/libadwaita, Qt, Electron, and legacy Linux applications. Modern libadwaita applications typically place hamburger menus in their header bar and do not automatically export traditional menubars over D-Bus.

## Decision
Build a **Hybrid Global Menu** pipeline behind a single normalized menu model (`mavericks-ipc::menu::MenuModel`):
1. **Phase 1–2 (Fallback first):** Top panel displays `[System] [Focused App Name] ... [Status/Clock]`, providing a clean fallback menu with supported generic actions (About, Preferences, Hide, Minimize, Close, Quit) without pretending unavailable items exist.
2. **Phase 4 (Adapters):** Add a dedicated menu discovery service (`menu-service`) with independent toolkit adapters (GTK `GMenu`/`GAction`, KDE/Qt AppMenu, legacy DBusMenu) translating into `MenuModel` so the top panel remains toolkit-agnostic.
3. Applications that only use in-window hamburger menus retain them cleanly inside their windows.

## Alternatives
1. **Strict global-menu-only:** Breaks usability on modern GNOME/libadwaita apps.
2. **No global menu at all:** Sacrifices a core part of the macOS-inspired top panel workflow for Mavericks-native and compatible apps.

## Consequences
- Panel UI never parses GTK, Qt, or DBusMenu protocol details directly.
- Phase 1 panel stays clean and functional immediately.

## Criteria for Reconsidering
Reconsider adapter priority if a unified Wayland global-menu protocol is standardized and widely adopted by GTK4 and Qt6 toolkits.
