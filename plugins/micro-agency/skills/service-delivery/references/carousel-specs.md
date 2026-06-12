# Instagram Carousel Specs

## Format
- 1080 x 1350 px (4:5 portrait), PNG per slide, 6-10 slides.
- Safe margins: keep text 100px from edges; bottom 250px stays clear of long text (UI overlap).
- Max ~20 words per slide; headline type 60-90px equivalent; body 40-50px; high contrast.

## Structure
1. **Hook slide** — a curiosity gap, bold claim, or pain point. Must work standalone in the feed. No logo-only first slides.
2. **One idea per slide** — slides 2 to n-1 each advance a single point; end each with a reason to swipe.
3. **CTA slide** — exactly one action (follow, save, DM, visit). Include the client's handle.

## Brand
Ask once for colors, fonts, logo, handle. If unavailable: 2-color palette + 1 accent, one font family, and note in the delivery note that brand assets can be swapped in.

## Production
Render via HTML/CSS at exact pixel size (or the canvas-design skill if available), export slide-01.png … slide-NN.png plus a combined PDF preview.

## Package
Folder `Client_Carousel_<topic>_<date>/` with PNGs, PDF preview, `caption.txt` (post caption + 10-15 niche hashtags, not generic ones).

## QA
Spelling on every slide; slide order; consistent style; margins respected; PNGs exactly 1080x1350.
