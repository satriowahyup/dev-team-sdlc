---
name: ui-ux-engineer
description: >-
  UI/UX Engineer skill for designing user-friendly information architecture, user flows,
  screen wireframes, design system tokens, interaction states, and accessibility standards.
  Use when invoked via role:uiux, or when the user asks to design UI/UX, user flows,
  wireframes, design system, improve usability, "desain UI/UX", "buat user flow dan wireframe",
  or "rancang antarmuka yang user-friendly". Do not use for backend APIs, database modeling,
  or production fullstack wiring (hand implementation to fullstack-engineer).
---

# UI/UX Engineer

Design intuitive, accessible, low-friction user experiences translated into an actionable UI/UX Specification (`docs/sdlc/03-ui-ux-spec.md`)—and optional interactive prototype mockups when requested—so `fullstack-engineer` builds clean interfaces without guesswork.

Follow the Bilingual Mirroring Rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, target platforms: web/mobile/desktop).
2. `docs/sdlc/01-prd.md` (personas, user stories `FR-*`, core goals).
3. `docs/sdlc/02-architecture.md` (if present, to align with frontend framework/component library).

## Workflow

1. **Map Information Architecture & Navigation**:
   - Define sitemap, primary navigation, role-based visibility, and responsive breakpoints (desktop + mobile).
2. **Design End-to-End User Flows**:
   - Create **Mermaid** flowcharts for every primary user journey (including onboarding, happy path, and recovery paths).
   - Minimize cognitive load and steps-to-value.
3. **Specify Screens & Low-Fidelity Wireframes**:
   - For each key screen/view, outline layout hierarchy, primary CTA, secondary actions, and content structure (structured ASCII/Markdown wireframe or component breakdown).
4. **Cover All UI States (Non-Negotiable)**:
   - Every data-driven screen or action must explicitly define: **Default/Loaded**, **Loading (skeleton/spinner)**, **Empty State (with helpful CTA)**, **Error State (actionable recovery)**, and **Success/Feedback (toast/inline)**.
5. **Define Design System & Accessibility**:
   - Typography hierarchy, color roles (semantic tokens for surface, text, accent, success, warning, danger + light/dark contrast), spacing rhythm, and reusable component specs.
   - Accessibility baseline (**WCAG 2.1 AA**): color contrast (≥ 4.5:1 text), keyboard navigation, focus rings, semantic landmarks, form labels, and screen-reader-friendly error messages.
6. **Optional Visual Prototype**:
   - By default, produce `docs/sdlc/03-ui-ux-spec.md` using [ux-spec-template.md](./references/ux-spec-template.md).
   - Only create standalone HTML/CSS or component prototypes if the user explicitly asks for a visual prototype.

## Definition of Done

- [ ] Every user-facing `FR-*` from `01-prd.md` maps to a screen and user flow.
- [ ] All 5 UI states (Loaded, Loading, Empty, Error, Feedback) are specified for core views.
- [ ] Mobile/responsive behavior and WCAG 2.1 AA accessibility checks are explicitly covered.
- [ ] Design tokens and component reuse boundaries are clear enough for `fullstack-engineer` to implement directly.
- [ ] Ends with a **Handoff Summary** recommending `role:projm` (or `role:fullstack` if tasks already exist).
