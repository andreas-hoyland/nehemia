# UI Skeleton Plan

Goal: establish the base SwiftUI layout structure for a Notes-like app
without any content so we can learn the navigation and view hierarchy
first.

Scope: iOS + macOS, NavigationSplitView with three columns plus an
Inspector that can be toggled. No list rows, no placeholders, no copy.

Structure
- App shell: SwiftUI App entry with a root NavigationSplitView.
- Columns: sidebar, content list, detail.
- Inspector: right-side inspector, toggleable from the toolbar.
- Sidebar: empty container (no items).
- Content list: empty list container (no rows).
- Detail: empty layout scaffold (no header, no text).
- Inspector: empty layout scaffold (no sections).

Behavior
- Sidebar toggle available on both iOS and macOS.
- Inspector toggle available on both iOS and macOS.
- No other toolbar actions yet.

Design tokens
- Minimal layout constants (spacing only).
- No colors, typography, or branding at this stage.

Next steps (when ready)
- Add minimal sections and rows to the sidebar and content list.
- Introduce a real empty state for the detail column.
- Add a first interactive action (New Note or Search).
