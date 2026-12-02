# Mavericks Design & Motion Tokens

## Visual Tokens (`mavericks-design`)

| Token | Value | Notes |
| :--- | :--- | :--- |
| `corner_small` | `8px` | Small buttons, menu items, badges |
| `corner_medium` | `12px` | Popovers, cards, panel menus |
| `corner_large` | `18px` | Dock pill, medium overlays |
| `corner_xlarge` | `24px` | Large containers, launcher |
| `spacing_small` | `4px` | Tight inline gaps |
| `spacing_medium` | `8px` | Standard internal padding |
| `spacing_large` | `16px` | Section padding |
| `spacing_xlarge` | `24px` | Outer margins |
| `panel_height` | `38px` | Range `36–40px`, positive exclusive zone |
| `dock_height` | `68px` | Range `64–76px`, zero exclusive zone |
| `dock_icon_size` | `48px` | Range `44–52px` |
| `dock_bottom_margin` | `10px` | Floating gap from bottom screen edge |
| `surface_bg` | `rgba(28, 30, 36, 0.82)` | Phase 1 translucent dark surface; compositor blur added in Phase 4 |
| `surface_border` | `rgba(255, 255, 255, 0.10)` | Subtle 1px hairline border |

## Spring Motion Presets (`mavericks-motion`)

Normalized mass $m = 1.0$, damping coefficient $c = 2 \zeta \sqrt{k m}$:

| Preset | Stiffness ($k$) | Damping Ratio ($\zeta$) | Primary Usage |
| :--- | :--- | :--- | :--- |
| `Gentle` | `180.0` | `0.95` | Panel and menu transitions |
| `Responsive` | `300.0` | `0.85` | Dock magnification and hover interactions |
| `Bouncy` | `240.0` | `0.70` | Launcher and application launch cues |
| `Heavy` | `140.0` | `1.00` | Workspace switching and Mission Control overview |
| `Quick` | `420.0` | `0.95` | Small buttons and icon state toggles |
