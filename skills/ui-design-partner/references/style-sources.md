# Style and reference sources

## Source hierarchy

### Core

1. **StyleKit — visual system and tokens**
   - Use one style page only.
   - Prefer the JSON endpoint over scraping rendered HTML: `https://www.stylekit.top/api/styles/<slug>`.
   - Examples: `soft-ui`, `stripe-style`, `apple-style`, `dashboard-layout`, `sidebar-fixed`, `bento-grid`.
   - Read `globalCss`, `tokens`, and `components`.
   - If the API has conflicting component recipes, choose the page's design document/global CSS as canonical and record the choice.

2. **UI Design Daily — concrete component patterns**
   - Use for tables, forms, empty states, dialogs, filters, and settings pages.
   - These are implementation references, not a full design system.

3. **style-extractor — reverse engineering a specific live site**
   - Use only when the user supplies a target site or a benchmark must be studied deeply.
   - Expected outputs: style guide, motion guide, evidence manifest.
   - Extract visual rules, not product IA, copy, or brand assets.

4. **Impeccable — final critique and audit**
   - Use for usability review, accessibility, responsive behavior, theming, and anti-pattern detection.
   - Target one page or component at a time; do not ask it to “polish the whole app” in one pass.

### Optional taste inputs

Use only outside the core workflow:

- Awwwards: full-site composition and brand expression
- MotionSites: motion and transitions
- 美叶: broad aesthetic references and moodboards
- Dribbble: local component and visual ideas

Do not treat these as correctness standards. They often omit responsive behavior, edge states, accessibility, and real data constraints.

## Layout references

- `https://www.stylekit.top/styles/dashboard-layout/showcase`
  - Good default for operations dashboards: KPI, action area, chart, detail.
- `https://www.stylekit.top/styles/sidebar-fixed/showcase`
  - Good for stable navigation and independently scrolling content.
- `https://www.stylekit.top/styles/bento-grid/showcase`
  - Use only for local, expressive areas. Avoid for the whole admin shell.
- `https://www.stylekit.top/styles/asymmetric-grid/showcase`
  - Generally avoid for enterprise admin; scanning and alignment suffer.

## Style selection rules

- The user's explicit preference wins over generic style guidance.
- If the user is undecided, compare no more than three directions.
- One visual style per project. A layout reference may come from another page, but it must not introduce a second visual language.
- Do not add Apple, Stripe, or Soft UI traits “because they look good.” Name which source owns the type, color, radius, shadow, and interaction rules.

## Validated project preset

- `soft-ui-enterprise.md` is the approved preset for data-dense enterprise dashboards.
- Use it when the user wants a soft indigo enterprise dashboard with one type scale and restrained status color.
