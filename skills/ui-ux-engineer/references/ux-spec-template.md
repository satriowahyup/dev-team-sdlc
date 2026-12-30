# UI/UX Specification — <Project Name>

- **Status**: `Draft` | `Approved`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: UI/UX Engineer (`role:uiux`)
- **Based On**: `docs/sdlc/01-prd.md`
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Design Principles & Target Platforms
- Target viewports (Desktop, Tablet, Mobile) and core usability goals.

## 2. Information Architecture & Sitemap
- Primary navigation, secondary routes, and role-gated views.

## 3. Core User Flows
```mermaid
flowchart TD
    Start["Entry Point"] --> Action["Primary Action"]
    Action -->|Success| Done["Confirmation View"]
    Action -->|Validation Error| Fix["Inline Error + Retry"]
```

## 4. Screen Specifications & Wireframes
### Screen 1: `<Screen Name>` (Maps to `FR-XX`)
- **Goal**: What the user accomplishes here.
- **Layout Hierarchy**: Header / Main content / Primary CTA / Secondary controls.
- **Wireframe Sketch**:
```text
+--------------------------------------------------+
| Header / Nav                         [Primary]   |
+--------------------------------------------------+
| Main Content Area                                |
+--------------------------------------------------+
```
- **UI States**:
  - **Loading**: Skeleton / progress indicator
  - **Empty**: Guidance copy + primary CTA
  - **Error**: Clear message + retry action
  - **Feedback**: Inline confirmation / toast

## 5. Design Tokens & Component System
- **Color Roles**: Background, Surface, Primary Accent, Text Primary/Muted, Success, Warning, Destructive.
- **Typography & Spacing**: Font scale, weights, spacing grid (e.g., 4px/8px base).
- **Core Components**: Buttons, Inputs, Forms, Modals/Drawers, Tables/Cards, Alerts.

## 6. Accessibility Checklist (WCAG 2.1 AA)
- [ ] Text contrast ≥ 4.5:1 (≥ 3:1 large text/UI controls)
- [ ] Full keyboard tab order and visible focus indicators
- [ ] Proper form labels, `aria-describedby` error links, and semantic headings

## 7. Handoff Summary
- **Completed**: User flows, screen specs, UI states, and design tokens documented.
- **Open UX Questions**: ...
- **Recommended Next Step**: Run `role:projm` to convert PRD + Architecture + UI/UX into technical tasks.
