# Production tool stack

These are real upstream GitHub repositories, pinned as optional submodules. Mad Men owns creative strategy and production routing; specialists handle layout, editing, rendering, or channel packaging. Load only the tool needed for the approved concept.

## Recommended routes

| Deliverable | Default | Alternative |
|---|---|---|
| Motion graphics, animated type, product demos | Remotion with licensed assets and a permitted local render | HyperFrames when HTML/CSS motion or a footage-first timeline is a better fit |
| Edit existing video, Reels, TikTok, Facebook video | HyperFrames for cuts, sound, captions, and export | Adobe Quick Cut for a connected Adobe workflow; Remotion for overlays and repeatable variants |
| Generate missing shots | Higgsfield only if the brief permits synthetic footage, an authorized account is available, and cost is acceptable | Use supplied or licensed footage instead |
| Photo editing and product images | Adobe photo cutout, batch edit, and retouch skills | Higgsfield for a generated scene, not to silently alter the real product |
| Flyers and original graphic compositions | Canva for editable layouts and resized versions | Anthropic canvas-design for an original static art direction; finish in a tool that meets the print/export spec |
| Facebook organic | Marketing Skills `social` for post copy; Canva for image/card; HyperFrames for video | Adobe for approved photo edits |
| Facebook paid ads | Marketing Skills `ad-creative` for the creative and copy; `ads` only for a brief or launch checklist; render in Canva/HyperFrames/Remotion | Match the specific [Meta Ads Guide placement](https://business-auth.facebook.com/business/ads-guide/update/image/facebook-feed/traffic/website). Don't publish or spend. |
| TikTok | Marketing Skills `social` for organic, `ad-creative` for paid; HyperFrames or Remotion for the asset | Check the [TikTok ad placement guide](https://ads.tiktok.com/help/article/tiktok-auction-in-feed-ads) for paid exports and the [Commercial Music Library guidance](https://ads.tiktok.com/help/article/commercial-music-library) for music. |

## Popularity and source quality

Repo-wide GitHub stars and forks were checked December 9, 2026. They're useful signals, not actual usage. Canva and Adobe rank lower than broad collections, but are first-party sources for their hands-on editors. HyperFrames and Remotion cover different video jobs; don't install both unless needed.

| Source repo | Stars | Forks | Role |
|---|---:|---:|---|
| [anthropics/skills](https://github.com/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0) | 206,288 | 24,147 | Original poster/flyer composition |
| [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills/tree/911ac974ec2f6891e99622f6fa4b5233fde86878) | 65,382 | 9,724 | Organic Facebook/TikTok and paid Meta creative |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes/tree/e13cd59d410cae63cd22e0dc73d1b3d70cf77e35) | 97,887 | 9,351 | Footage editing, recuts, captions and HTML motion/MP4 |
| [remotion-dev/skills](https://github.com/remotion-dev/skills/tree/95b307d6c8b2de01548b5c8f8a1e396c18c83bbd) | 9,065 | 1,028 | Programmatic motion design, captioned compositions and render |
| [higgsfield-ai/skills](https://github.com/higgsfield-ai/skills/tree/27000402070db19d958789d05b3b52b6f4718d7c) | 2,169 | 383 | Optional generation of footage or product images |
| [adobe/skills](https://github.com/adobe/skills/tree/fcf4dcb5a02b58e4e1fb14ffb7f18862a5f0c0c0) | 347 | 108 | Photo cutouts, portrait retouching, batch edits, audio cleanup and quick cuts |
| [canva-sdks/canva-skills](https://github.com/canva-sdks/canva-skills/tree/48588a14bb4910377c36b57406b69b59e7896259) | 194 | 52 | Editable flyers and social graphics |

## Load on demand

1. Start with [Ad Production](../skills/ad-production/SKILL.md).
2. Select a route and look up its exact skill paths, commit, and license notes in [the lockfile](upstreams.lock.json). Use an already-enabled official connector when that connector supports the action. Don't substitute an unverified skill with a similar name.
3. If you need the repo files locally, from a Mad Men checkout run the command for **one** selected path, e.g. `git submodule update --init --depth 1 upstream/hyperframes`. This fetches the pinned repository; it does not install tools, run code or authorize transfers. Inspect the selected skill and any referenced code before choosing to use it. Use the tool's official installation instructions only if the runtime needs it. For a chat without a filesystem, paste the relevant pinned skill and its required references into the thread or use a supported already-connected tool.
4. Verify licensing before rendering or redistributing: repo license, tool/service terms, music/images/fonts, and account plan are separate. [Remotion licensing](https://www.remotion.dev/docs/license/pricing) is separate from access to the skill files. No third-party skill text is copied into Mad Men.
5. Keep account access, uploads, paid renders, scheduling, publication, campaign creation, and spend out of the default workflow. Use approved assets and tools; never put credentials or private client media in this public repo.
