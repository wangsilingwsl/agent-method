# Soft UI enterprise preset

Validated through a cloud-platform admin prototype. This is a preset, not a universal requirement.

## When to use

- enterprise admin or operations platform
- user wants rounded, approachable surfaces without a consumer-app feel
- primary brand preference is indigo/soft purple
- dense tables and task workflows still need clear hierarchy

## Source

- StyleKit Soft UI: `https://www.stylekit.top/zh/styles/soft-ui`
- StyleKit API: `https://www.stylekit.top/api/styles/soft-ui`
- Layout structure: Dashboard Layout + Fixed Sidebar

## Foundations

### Type

- Font: Inter, fallback `-apple-system`, `PingFang SC`
- Scale: `12 / 14 / 16 / 20 / 28 / 36`
- Weights: `400 / 500 / 600`
- No arbitrary half-step sizes

### Color

- Brand: `#6366F1`
- Brand strong: `#4F46E5`
- Brand soft: `#EEF2FF`
- Canvas: `#F1F5F9`
- Card: `#FFFFFF`
- Heading: `#1F2937`
- Body: `#4B5563`
- Muted: `#6B7280`
- Success: `#047857` / `#ECFDF5`
- Warning: `#B45309` / `#FFFBEB`
- Danger: `#B91C1C` / `#FEF2F2`
- Info: `#0369A1` / `#F0F9FF`

Use status colors in small areas. Do not fill every badge.

### Spacing

- Base scale: `8 / 16 / 24 / 32`
- Page content inset: `24px`
- Card padding: `24px`
- Grid gap: `24px`
- Table first/last cell inset: `24px`

### Radius

- Controls: `16px`
- Cards: `24px`
- Sidebar/topbar shell: `24px`
- Status pills: `999px`
- Checkbox: `18px` square, `6px` radius
- Avoid sharp corners and avoid making every element a pill

### Shadow

- Card: `0 10px 28px rgba(148,163,184,.18)`
- Primary button: `0 10px 24px rgba(99,102,241,.25)`
- Secondary button: `0 8px 18px rgba(148,163,184,.16)`
- Segmented control: `0 6px 16px rgba(148,163,184,.12)`
- Checkbox checked: `0 3px 8px rgba(99,102,241,.18)`
- Active sidebar item: background plus inset highlight only; no outward shadow

## Layout model

- Rounded left sidebar, 240px class
- Rounded top bar
- KPI band as one surface with internal dividers rather than four competing cards
- Main row: task queue + health panel
- Bottom row: trend chart + recent activity
- Cards in the same row share a bottom edge
- Table/detail panels equal height

## Component rules

### Navigation

- 40px item height
- 16px radius
- Active item: soft indigo background, no outward shadow
- Section labels use 12px muted text

### Buttons

- 42px height
- 16px radius
- Primary: soft indigo shadow and hover lift
- Secondary: white surface with soft gray shadow
- Row actions: 32px height, 12px radius, min-width 72px

### Tables

- Header 12px, body 14px
- First/last cell inset 24px
- Selected row uses background + checkbox; no decorative vertical line
- Checkbox is a soft 18px square

### Activity

- Plain text rows
- No avatars or action badges unless they carry essential meaning

## Avoid

- decorative English eyebrow labels
- wide letter-spacing on Chinese subtitles
- multiple colorful badge fills
- outward shadow on active nav rows
- one-off font sizes or spacing
- mixing Stripe 8px controls or Apple 17px body into this preset
