#!/usr/bin/env python3
"""Generate the Russia visa-photo SEO page (rule id=17) for the Pages repo,
cross-link it into all 21 existing country page footers, update sitemap.xml.
Specs from live /api/rules id=17 on 2026-12-01:
  17 Russia  35x45mm  413x531px  white #FFFFFF  headwear: No
All: head 70-80%, eyes 60-70%, top margin 2-10%, glasses allowed."""
import os, datetime

REPO = os.path.expanduser("~/visaphotos/pages-repo")
BASE = "https://xinwuc.github.io/visaphotos-web"

GUIDES = [  # all 21 existing guides (current footer order)
    ("china-visa-photo", "China visa photo (33x48mm)"),
    ("us-visa-photo", "US visa photo (2x2\u201d)"),
    ("schengen-visa-photo", "Schengen visa photo (35x45mm)"),
    ("japan-visa-photo", "Japan visa photo (35x45mm)"),
    ("uk-visa-photo", "UK visa photo (35x45mm)"),
    ("canada-visa-photo", "Canada visa photo (50x70mm)"),
    ("india-visa-photo", "India visa photo (2x2\u201d)"),
    ("south-korea-visa-photo", "South Korea visa photo (35x45mm)"),
    ("uae-visa-photo", "UAE visa photo (43x55mm)"),
    ("france-visa-photo", "France visa photo (35x45mm)"),
    ("australia-visa-photo", "Australia visa photo (35x45mm)"),
    ("germany-visa-photo", "Germany visa photo (35x45mm)"),
    ("singapore-visa-photo", "Singapore visa photo (35x45mm)"),
    ("thailand-visa-photo", "Thailand visa photo (35x45mm)"),
    ("turkey-visa-photo", "Turkey visa photo (35x45mm)"),
    ("mexico-visa-photo", "Mexico visa photo (35x45mm)"),
    ("brazil-visa-photo", "Brazil visa photo (3x4cm)"),
    ("saudi-arabia-visa-photo", "Saudi Arabia visa photo (4x6cm)"),
    ("new-zealand-visa-photo", "New Zealand visa photo (35x45mm)"),
    ("malaysia-visa-photo", "Malaysia visa photo (35x50mm)"),
    ("philippines-visa-photo", "Philippines visa photo (35x45mm)"),
]
NEW = [("russia-visa-photo", "Russia visa photo (35x45mm)")]

def footer_links(guides):
    return ' &middot; '.join(f'<a href="/{s}/">{l}</a>' for s, l in guides)

ALL_FOOTER = footer_links(GUIDES + NEW) + ' &middot; <a href="/print-photo-sheet/">Print a photo sheet at home</a>'
INSERT = ' &middot; <a href="/russia-visa-photo/">Russia visa photo (35x45mm)</a>'

PAGES = {
"russia": dict(
    slug="russia-visa-photo", country="Russia",
    dims_long="35 x 45 mm", dims_short="35x45mm", px="413 x 531 px",
    head_mm="31&ndash;36 mm", frame_mm="45 mm",
    title="Russia Visa Photo Requirements: 35x45mm Size, Specs &amp; Check Tool (2026)",
    desc="Russian visa photo requirements explained: 35x45mm portrait, plain white background, head 70-80% of frame. Check your photo for free with our online Russia visa photo checker.",
    intro="Applying for a Russian visa? Russia uses the 35 x 45 mm biometric portrait on a plain white background with the face large in the frame. Many applicants send a 2x2&quot; US-style square, a 33x48mm China-style photo, or an old paper-format photo and get rejected at the consulate. This page lists the exact photo rules for a Russian visa application and links to a free online tool that checks your photo against every single one of them.",
    bg_cell="<strong>Plain white</strong> background (per the tool&rsquo;s Russia preset, #FFFFFF), no shadows, no pattern",
    hw_cell="Not allowed (including religious), face fully visible",
    wrong2="A busy or tinted background, a visible shadow behind the shoulder, or a strong hotspot will fail. Russia expects a clean white background. Shoot in even light in front of a plain white wall, or let the tool replace the background for you.",
    faq_q2="Does Russia accept the same photo as other 35x45mm countries?",
    faq_a2="Mostly &mdash; Russia uses the common 35 x 45 mm biometric format on a plain <strong>white</strong> background, so a photo compliant with a 35x45mm white-background spec works. Some Russian e-visa and biometric procedures specify their own variants, so confirm with your visa office if in doubt.",
),
}

TEMPLATE = """<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>{title}</title>
  <meta name="description" content="{desc}" />
  <link rel="canonical" href="{base}/{slug}/" />
  <meta property="og:title" content="{title}" />
  <meta property="og:description" content="Exact 2026 {country} visa photo specs + a free online tool that checks your photo against every rule." />
  <meta property="og:type" content="website" />
  <meta property="og:url" content="{base}/{slug}/" />
  <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
  <style>
    body {{ font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; margin: 0; color: #1a202c; line-height: 1.65; background: #fff; }}
    main {{ max-width: 720px; margin: 0 auto; padding: 2rem 1.25rem 4rem; }}
    h1 {{ font-size: 1.7rem; line-height: 1.3; }}
    h2 {{ font-size: 1.25rem; margin-top: 2rem; }}
    table {{ border-collapse: collapse; width: 100%; margin: 1rem 0; }}
    th, td {{ border: 1px solid #e2e8f0; padding: .5rem .75rem; text-align: left; font-size: .95rem; }}
    th {{ background: #f7fafc; }}
    .cta {{ display: inline-block; background: #2563eb; color: #fff; padding: .7rem 1.3rem; border-radius: .5rem; text-decoration: none; font-weight: 600; margin: .5rem 0; }}
    .cta:hover {{ background: #1d4ed8; }}
    footer {{ border-top: 1px solid #e2e8f0; padding-top: 1rem; margin-top: 3rem; font-size: .85rem; color: #64748b; }}
    .faq details {{ margin: .5rem 0; }}
    .faq summary {{ cursor: pointer; font-weight: 600; }}
  </style>
</head>
<body>
<main>
  <h1>{country} Visa Photo Requirements: {dims_short} Size &amp; Full Specs</h1>
  <p>{intro}</p>

  <p><a class="cta" href="/">Check my photo for free (no signup)</a></p>

  <h2>Quick spec table (2026)</h2>
  <table>
    <tr><th>Requirement</th><th>Value</th></tr>
    <tr><td>Print size</td><td><strong>{dims_long}</strong> (portrait)</td></tr>
    <tr><td>Resolution (print file)</td><td>300 DPI &rarr; {px}</td></tr>
    <tr><td>Head height</td><td><strong>70&ndash;80%</strong> of frame height (approx. {head_mm}, chin to crown)</td></tr>
    <tr><td>Eye level</td><td>60&ndash;70% up from the bottom of the frame</td></tr>
    <tr><td>Top margin (forehead to top edge)</td><td>2&ndash;10% of frame height</td></tr>
    <tr><td>Background</td><td>{bg_cell}</td></tr>
    <tr><td>Glasses</td><td>Allowed (no glare, frames not touching eyebrows; safest is without)</td></tr>
    <tr><td>Headwear</td><td>{hw_cell}</td></tr>
    <tr><td>Expression</td><td>Neutral, mouth closed, eyes open and visible</td></tr>
    <tr><td>Recency</td><td>Taken within the last 6 months</td></tr>
  </table>

  <h2>The 3 rules most people get wrong</h2>
  <p><strong>1. The face is too small.</strong> The photo must show the face relatively large: the head (chin to crown) should fill 70&ndash;80% of the frame height, roughly {head_mm} in a {frame_mm} frame. A phone photo taken at arm&rsquo;s length almost always has the face too small. The checker measures your face and tells you exactly how to re-frame.</p>
  <p><strong>2. Background isn&rsquo;t plain enough.</strong> {wrong2}</p>
  <p><strong>3. Wrong size for the consulate.</strong> Many applicants hand in 2x2 inch (US-style) or 33x48mm (China-style) photos. The {country} standard is <strong>{dims_long}</strong> &mdash; our tool outputs the correct file plus a 4x6&quot; print sheet you can cut at home.</p>

  <h2>How to fix a rejected photo</h2>
  <ol>
    <li>Upload your photo to the free checker at <a href="/">VisaPhotos</a>.</li>
    <li>Select the {country} rule &mdash; it measures face position, size, and background against the {dims_short} spec.</li>
    <li>If it fails, retake or re-frame per the instructions &mdash; the tool shows what to adjust.</li>
    <li>Download the compliant {dims_short} photo <em>and</em> a 4x6&quot; print sheet for home printing.</li>
  </ol>

  <h2 class="faq-title" id="faq">FAQ</h2>
  <div class="faq">
    <details>
      <summary>What size is a {country} visa photo?</summary>
      <p>{dims_long} for printed photos. At 300 DPI the digital file is {px}. The tool&rsquo;s export matches the print spec, so it works for both online upload and home printing.</p>
    </details>
    <details>
      <summary>{faq_q2}</summary>
      <p>{faq_a2}</p>
    </details>
    <details>
      <summary>Can I wear glasses?</summary>
      <p>Glasses are allowed but risky: no reflections or glare, frames must not touch your eyebrows, and thin frames are preferred. The safest option is to submit without glasses.</p>
    </details>
    <details>
      <summary>How many photos do I need?</summary>
      <p>Usually 1&ndash;2, depending on visa type. A 4x6&quot; print sheet gives you multiple copies, ready to cut.</p>
    </details>
  </div>

  <footer>
    <p><a href="/">VisaPhotos &mdash; free online visa photo checker</a> {footer}</p>
    <p>Sizes match the VisaPhotos {country} preset ({dims_short}). Requirements can vary by visa type and consulate &mdash; always confirm with your visa office.</p>
  </footer>
</main>
</body>
</html>
"""

written = []
for key, p in PAGES.items():
    d = dict(p, base=BASE, footer=ALL_FOOTER)
    html = TEMPLATE.format(**d)
    path = os.path.join(REPO, p["slug"], "index.html")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write(html)
    written.append(p["slug"])

# Cross-link the new page into the footers of all 21 existing country pages
updated, skipped = [], []
for slug, label in GUIDES:
    path = os.path.join(REPO, slug, "index.html")
    with open(path) as f:
        html = f.read()
    if "russia-visa-photo" in html:
        skipped.append(slug + " (already linked)")
        continue
    if '<a href="/print-photo-sheet/">Print a photo sheet at home</a>' not in html:
        skipped.append(slug + " (no print-sheet anchor)")
        continue
    html = html.replace('<a href="/print-photo-sheet/">Print a photo sheet at home</a>',
                        INSERT + ' &middot; <a href="/print-photo-sheet/">Print a photo sheet at home</a>', 1)
    with open(path, "w") as f:
        f.write(html)
    updated.append(slug)

# Sitemap: add the new URL
sp = os.path.join(REPO, "sitemap.xml")
with open(sp) as f:
    sm = f.read()
today = datetime.date(2026, 12, 1).isoformat()
added = 0
for key, p in PAGES.items():
    url = f"{BASE}/{p['slug']}/"
    if url not in sm:
        sm = sm.replace("</urlset>",
            f'  <url>\n    <loc>{url}</loc>\n    <lastmod>{today}</lastmod>\n  </url>\n</urlset>')
        added += 1
with open(sp, "w") as f:
    f.write(sm)

print("written:", written)
print("updated footers:", len(updated))
print("skipped:", skipped)
print("sitemap urls:", sm.count("<url>"), "(added", str(added) + ")")
