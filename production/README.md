# Account-free production

No account, API key, cloud editor, remote font, or upload is required to make assets. Clone Mad Men and use local applications. Download tools once through your package manager or the official releases; rendering needs no internet after setup. The source pins are optional references, not binaries or an installer.

| Job | Open-source tool | Editable master | Delivery |
|---|---|---|---|
| Flyers, posters, brand graphics, Facebook images | [Inkscape](https://inkscape.org/develop/getting-started/) | SVG with named groups, editable text, and local assets | PNG or PDF |
| Color-managed commercial print and bleed | [Scribus](https://www.scribus.net/) | SLA plus fonts and linked art | Printer-requested PDF/X after preflight |
| Layered retouching, cutouts, masks and composites | [GIMP](https://www.gimp.org/docs/) | XCF and the original photo | PNG/JPEG |
| Repeatable crops, resizing, format conversion and batches | [ImageMagick](https://imagemagick.org/command-line-tools/) | Original images and saved commands | PNG/JPEG/WebP |
| Motion graphics and 2D/3D animation | [Blender](https://docs.blender.org/manual/en/latest/advanced/command_line/render.html) | BLEND and local assets | Frame sequence or video |
| Timeline editing and captions | [Kdenlive](https://docs.kdenlive.org/en/exporting.html) | KDENLIVE project and footage | MP4 and SRT when needed |
| Headless cuts, crops, captions, and audio transcode | [FFmpeg](https://ffmpeg.org/ffmpeg.html) and ffprobe | Source clips, edit decisions, commands, and captions | Verified MP4 and SRT when needed |

For Facebook and TikTok, use the pinned Marketing Skills `social` and `ad-creative` text guidance as optional references. Do not use external account-management, research, publishing, or ad-buying integrations. Package the asset with post copy or paid primary text, headline, CTA, and variant labels. If offline, use the saved placement spec or state that the output is a review proof pending a current placement check.

For print, confirm bleed, fonts, color profile and PDF/X requirements with the printer; an SVG-to-PDF export is not a print-shop preflight. Keep assets and fonts local. No cloud media generation, cloud stock, remote fonts, or hosted transcription; use supplied or licensed files and local recordings or caption text.

## Verify your local install

With Inkscape, ImageMagick and FFmpeg/ffprobe (with libx264) installed:

```sh
bash production/offline-smoke.sh
```

The test uses the bundled [editable SVG](templates/proof-card.svg) and local system fonts to render PNG and PDF, make a cropped JPEG, and encode a two-second 1080×1920 MP4. It refuses to overwrite existing outputs. Run with the network disconnected if you want to verify the environment can produce assets without it. It checks the basic toolchain, not platform acceptance or commercial print compliance.

See [the source lock](upstreams.lock.json) for actual repos and exact commits. Nothing is fetched or executed automatically; no managed account is necessary for production.
