---
name: ad-production
description: Turn approved campaign concepts into editable flyers, photo edits, Facebook posts or ads, motion graphics, and finished TikTok videos using only local open-source tools.
---

# Ad Production

Use after creative directions exist. If the user wants concepts first, use [Campaign Creative](../campaign-creative/SKILL.md). Make the concepts the user wants produced rather than replacing their slate with resizes of one design.

## Ship actual work

Identify the chosen creative route, deliverable and placement, product proof, approved sources, and export requirements. Read the [local production guide](../../production/README.md) and choose one primary tool. Use only locally available tools, assets and fonts. Do not route to cloud editors or paid renderers, use API keys or accounts, fetch hidden dependencies during a render, or upload, publish, schedule, or spend.

- **Graphic design and static social:** create the master as an editable SVG; use Inkscape for layout, rendering and vector export. Package assets, preserve editable type and groups, and inspect the actual crop at phone size. Use Scribus for print-shop workflows if bleed, color management or PDF/X is required.
- **Photo editing:** use GIMP for layered edits, masking, color correction and compositing; preserve XCF plus originals. Use ImageMagick for repeatable batch crops, resize, levels or conversion. Inspect mask edges, color and contrast at actual size. Don't edit away real product limitations or invent before-and-after proof.
- **Motion and video:** use a local Blender project for motion design, Kdenlive to edit supplied footage, or FFmpeg for deterministic cuts, overlays and export. Hand over the editable project, assets, captions and a playable MP4 where requested. Check dimensions, duration, legibility, audio synchronization and playback. Use local recordings or approved supplied assets; do not promise generated footage or a voice model if none is available.
- **Facebook and TikTok:** write channel-appropriate copy and ship an asset plus caption/CTA. Paid ads additionally get primary text, headline and named variants. Adapt layout for the placement; no publishing, live campaign setup, or ad spend.

Check the necessary binaries first. If a tool is missing, use another installed local option or hand back the editable SVG, project spec, or timeline as a clearly labeled partial result. Never call a draft a rendered asset. For a quick proof, see the included offline smoke test.
