# Workflow reference

## 1. Scenario intake

Prefer natural language over a form. Extract:

- product type and purpose
- primary users and their repeated tasks
- current pain or reason for redesign
- desired feeling and explicit dislikes
- density and device constraints
- technical stack and existing design system
- what must stay unchanged

Ask only for gaps that affect a real design decision. Do not ask the user to design the interface.

## 2. Decision tiers

- **T0 — reversible conventions:** spacing, naming, component reuse, minor copy. Decide and record.
- **T1 — sensible default exists:** layout pattern, card structure, chart choice, interaction pattern. Proceed with a default and record why.
- **T2 — directional or high blast radius:** style direction, information architecture, permissions, destructive actions, data migration, public release. Present options and wait for approval.

## 3. Design contract

For medium or large work, persist a contract before implementation. Keep it short enough to use.

```markdown
# <project> UI Direction

## Goal
What user/business outcome the UI must improve.

## Non-goals
What this change will not do.

## Users and core tasks
Who uses it and what they repeatedly need to do.

## Visual system
One chosen style and source. Explicitly reject mixed styles.

## Typography
One scale, one weight set.

## Color
Brand, text, surfaces, borders, semantic states, usage limits.

## Layout
Grid, page padding, card padding, gap, sidebar/header behavior.

## Components
Buttons, inputs, tables, badges, drawers, dialogs, empty/loading/error states.

## Responsive behavior
Desktop, tablet, mobile.

## Acceptance criteria
Measured values and observable behavior. Include screenshot sizes.
```

## 4. Prototype gate

Use a prototype when the user needs to see visual direction before code changes.

- Keep content equal across variants.
- Use the same structure to compare style, not different content.
- Show type scale, spacing, radius, colors, and component states.
- Capture real screenshots and inspect them.
- Do not claim production readiness from a static prototype.

## 5. Implementation gate

Before editing:

- identify the actual pages/components affected
- preserve current backend contracts
- list unsupported prototype fields/actions
- define loading, empty, error, disabled, selected, focus, and permission states

During implementation:

- centralize tokens
- migrate shared components before one-off screens
- avoid duplicating variants
- keep the existing app functional

## 6. Delivery

Report:

- actual changed files
- verification commands actually run
- screenshots used for visual regression
- unsupported prototype data or interactions
- remaining risks and follow-up work
