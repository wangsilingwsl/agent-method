# Visual regression checklist

## Capture

Use real screenshots, not code inspection alone.

Suggested widths:

- 1440px desktop
- 1024px tablet
- 390px mobile

For local pages, a headless Chrome capture is sufficient:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --hide-scrollbars \
  --window-size=1440,1000 --virtual-time-budget=5000 \
  --screenshot=/absolute/path/page.png http://127.0.0.1:4173/page.html
```

Use full-page capture for long mobile pages.

## Typography

- One scale only. Flag arbitrary half-step sizes.
- Heading weights and letter spacing match the chosen style.
- Chinese text does not use wide English letter-spacing.
- No duplicate-looking text caused by inherited tracking, shadows, or transforms.
- Table text, labels, buttons, and metadata use consistent sizes.

## Alignment and spacing

- Page padding, card padding, table first/last cells, and toolbar insets line up.
- Cards in one row have equal height and a shared bottom edge.
- Table and side detail panel align at the bottom.
- No large unexplained blank area below table rows.
- Icon, title, metadata, badge, and action columns share a center line.

## Radius and elevation

- Radii come from the chosen scale only.
- Shadows come from the chosen shadow tokens only.
- Compact nav items do not cast outward shadows onto adjacent rows.
- Checkbox and input shadows are proportionate to their size.
- No hard gray shadow when the style requires tinted soft shadow.
- No shadow is used merely to create fake depth where spacing should do the job.

## Color

- One primary accent.
- Status colors appear only where they communicate state.
- Avoid full-color pills for every label.
- Check contrast for body text, muted text, buttons, and colored status text.
- Do not mix multiple accent palettes.

## Content and semantics

- Remove decorative English labels unless they add real meaning.
- Remove duplicate avatars and badges.
- No fake backend fields in production UI.
- Prototype-only data is clearly labeled.
- Destructive actions are visually distinct and confirmed.

## Interaction states

Check:

- hover
- focus-visible
- active/pressed
- selected
- disabled
- loading
- empty
- error
- success

Motion must respect reduced-motion preferences where implemented.

## Final report

Report:

- screenshots checked
- issues found and fixed
- remaining visual gaps
- any checks that could not be run
