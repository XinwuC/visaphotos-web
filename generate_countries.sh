#!/bin/bash

# Country data: slug|Display Name|Size(mm)|Background|Head Height(%)|Notes
COUNTRIES=(
  "algeria|Algeria|35x45mm|White|70-80|Standard ICAO size"
  "angola|Angola|35x45mm|White|70-80|Standard ICAO size"
  "ghana|Ghana|35x45mm|White|70-80|Standard ICAO size"
  "ethiopia|Ethiopia|35x45mm|White|70-80|Standard ICAO size"
  "tanzania|Tanzania|35x45mm|White|70-80|Standard ICAO size"
  "bangladesh|Bangladesh|35x45mm|White|70-80|Standard ICAO size"
  "sri-lanka|Sri Lanka|35x45mm|White|70-80|Standard ICAO size"
  "nepal|Nepal|35x45mm|White|70-80|Standard ICAO size"
  "myanmar|Myanmar|35x45mm|White|70-80|Standard ICAO size"
  "cambodia|Cambodia|35x45mm|White|70-80|Standard ICAO size"
  "laos|Laos|35x45mm|White|70-80|Standard ICAO size"
  "albania|Albania|35x45mm|White|70-80|Schengen-style requirements"
  "bosnia|Bosnia and Herzegovina|35x45mm|White|70-80|Schengen-style requirements"
  "north-macedonia|North Macedonia|35x45mm|White|70-80|Schengen-style requirements"
  "montenegro|Montenegro|35x45mm|White|70-80|Schengen-style requirements"
  "moldova|Moldova|35x45mm|White|70-80|Standard ICAO size"
  "belarus|Belarus|35x45mm|White|70-80|Standard ICAO size"
  "bolivia|Bolivia|35x45mm|White|70-80|Standard ICAO size"
  "ecuador|Ecuador|35x45mm|White|70-80|Standard ICAO size"
  "paraguay|Paraguay|35x45mm|White|70-80|Standard ICAO size"
  "uruguay|Uruguay|35x45mm|White|70-80|Standard ICAO size"
  "fiji|Fiji|35x45mm|White|70-80|Standard ICAO size"
  "papua-new-guinea|Papua New Guinea|35x45mm|White|70-80|Standard ICAO size"
)

TEMPLATE_FILE="china-visa-photo/index.html"

for entry in "${COUNTRIES[@]}"; do
  IFS='|' read -r slug name size_mm bg head_pct notes <<< "$entry"
  
  # Extract dimensions from size_mm
  width=$(echo "$size_mm" | cut -dx -f1)
  height=$(echo "$size_mm" | cut -dx -f2)
  
  # Calculate pixel dimensions at 300 DPI
  px_width=$(echo "$width * 300 / 25.4" | bc)
  px_height=$(echo "$height * 300 / 25.4" | bc)
  
  # Calculate head height in mm
  head_min_mm=$(echo "$width * $head_pct / 100" | bc | cut -d. -f1)
  head_max_mm=$((head_min_mm + 3))
  
  mkdir -p "$slug-visa-photo"
  
  cat > "$slug-visa-photo/index.html" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <!-- Verification placeholders: fill content=*** codes when accounts exist -->
  <meta name="google-site-verification" content="" />
  <meta name="msvalidate.01" content="" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>$name Visa Photo Requirements: ${size_mm} Size &amp; Specs (2026)</title>
  <meta name="description" content="$name visa photo requirements explained: ${size_mm} (${px_width}x${px_height} px at 300 DPI), $bg background, head $head_pct% of frame. Check your photo free online." />
  <link rel="canonical" href="https://xinwuc.github.io/visaphotos-web/$slug-visa-photo/" />
  <meta property="og:title" content="$name Visa Photo Requirements: ${size_mm} Size &amp; Specs (2026)" />
  <meta property="og:description" content="$name visa photo requirements explained: ${size_mm} (${px_width}x${px_height} px at 300 DPI), $bg background, head $head_pct% of frame. Check your photo free online." />
  <meta property="og:type" content="website" />
  <meta property="og:url" content="https://xinwuc.github.io/visaphotos-web/$slug-visa-photo/" />
  <link rel="icon" type="image/svg+xml" href="https://xinwuc.github.io/visaphotos-web/favicon.svg" />
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; margin: 0; color: #1a202c; line-height: 1.65; background: #fff; }
    main { max-width: 720px; margin: 0 auto; padding: 2rem 1.25rem 4rem; }
    h1 { font-size: 1.7rem; line-height: 1.3; }
    h2 { font-size: 1.25rem; margin-top: 2rem; }
    table { border-collapse: collapse; width: 100%; margin: 1rem 0; }
    th, td { border: 1px solid #e2e8f0; padding: .5rem .75rem; text-align: left; font-size: .95rem; }
    th { background: #f7fafc; }
    .cta { display: inline-block; background: #2563eb; color: #fff; padding: .7rem 1.3rem; border-radius: .5rem; text-decoration: none; font-weight: 600; margin: .5rem 0; }
    .cta:hover { background: #1d4ed8; }
    footer { border-top: 1px solid #e2e8f0; padding-top: 1rem; margin-top: 3rem; font-size: .85rem; color: #64748b; }
    .faq details { margin: .5rem 0; }
    .faq summary { cursor: pointer; font-weight: 600; }
  </style>
  <script data-goatcounter="https://visa-photos.goatcounter.com/count" async src="//gc.zgo.at/count.js"></script>
  <script type="application/ld+json">{"@context": "https://schema.org", "@graph": [{"@type": "FAQPage", "mainEntity": [{"@type": "Question", "name": "What size is a $name visa photo?", "acceptedAnswer": {"@type": "Answer", "text": "${width} x ${height} mm for printed photos. A 300 DPI print file is ${px_width} x ${px_height} pixels."}}, {"@type": "Question", "name": "Can I use a selfie for my $name visa photo?", "acceptedAnswer": {"@type": "Answer", "text": "Only if it meets every spec: correct background color, head proportion ($head_pct% of frame height), neutral expression, and good lighting. Most selfies fail the background or face-size check - use a free checker tool before submitting."}}, {"@type": "Question", "name": "Can I wear glasses in my $name visa photo?", "acceptedAnswer": {"@type": "Answer", "text": "Allowed (no glare, no frames covering eyes; safest is without)."}}, {"@type": "Question", "name": "How do I take a compliant photo at home?", "acceptedAnswer": {"@type": "Answer", "text": "Stand facing a plain wall in bright, even light, keep a neutral expression, and upload the photo to VisaPhotos. The tool measures face position, background, and size against the official rule and tells you exactly what to fix - or produces the compliant photo for you."}}, {"@type": "Question", "name": "What if my photo gets rejected?", "acceptedAnswer": {"@type": "Answer", "text": "Run it through the free checker first: it shows pass/fail per rule (head height, eye level, top margin, background). Fix the flagged item, re-check, then download the compliant 300 DPI file or a print sheet."}}]}, {"@type": "BreadcrumbList", "itemListElement": [{"@type": "ListItem", "position": 1, "name": "VisaPhotos", "item": "https://xinwuc.github.io/visaphotos-web/"}, {"@type": "ListItem", "position": 2, "name": "$name Visa Photo Requirements: ${size_mm} Size & Specs (2026)", "item": "https://xinwuc.github.io/visaphotos-web/$slug-visa-photo/"}]}]}</script>
</head>
<body>
<main>
  <h1>$name Visa Photo Requirements: ${size_mm} Size &amp; Full Specs</h1>
  <p>Applying for a $name visa or passport? The photo is one of the most common reasons
  applications get rejected. This page lists the exact photo rules for $name Visa (${size_mm}) and links to a
  free online tool that checks your photo against every single one of them.</p>

  <p><a class="cta" href="https://xinwuc.github.io/visaphotos-web/">Check my photo for free (no signup)</a></p>

  <h2>Quick spec table (2026)</h2>
  <table>
    <tr><th>Requirement</th><th>Value</th></tr>
    <tr><td>Print size</td><td><strong>${width} x ${height} mm</strong> (portrait)</td></tr>
    <tr><td>Print file (300 DPI)</td><td><strong>${px_width} x ${px_height} px</strong>, JPG</td></tr>
    <tr><td>Head height (chin to crown)</td><td><strong>$head_pct%</strong> of frame height (approx. ${head_min_mm}-${head_max_mm} mm)</td></tr>
    <tr><td>Eye level</td><td>45-65% up from the bottom of the frame</td></tr>
    <tr><td>Top margin</td><td>6.25-10.42% of frame height</td></tr>
    <tr><td>Background</td><td><strong>$bg</strong> (#FFFFFF)</td></tr>
    <tr><td>Glasses</td><td>Allowed</td></tr>
    <tr><td>Headwear</td><td>No</td></tr>
    <tr><td>Expression</td><td>Neutral, mouth closed, eyes open and visible</td></tr>
  </table>

  <h2>How to get a compliant photo in 3 steps</h2>
  <ol>
    <li>Upload any clear portrait photo to the free checker at <a href="https://xinwuc.github.io/visaphotos-web/">VisaPhotos</a>.</li>
    <li>Pick <strong>$name &middot; $name Visa (${size_mm})</strong> &mdash; the tool measures face position,
    background, and size against the official rule and shows pass/fail per requirement.</li>
    <li>Fix anything flagged (the tool tells you exactly which slider or re-shoot fixes it), then download a
    compliant 300 DPI photo or a 4&#215;6&quot; print sheet with multiple copies.</li>
  </ol>

  <h2 id="faq">FAQ</h2>
  <div class="faq">
    <details>
      <summary>What size is a $name visa photo?</summary>
      <p>${width} x ${height} mm for printed photos. A 300 DPI print file is ${px_width} x ${px_height} pixels.</p>
    </details>
    <details>
      <summary>Can I use a selfie for my $name visa photo?</summary>
      <p>Only if it meets every spec: correct background color, head proportion ($head_pct% of frame height), neutral expression, and good lighting. Most selfies fail the background or face-size check - use a free checker tool before submitting.</p>
    </details>
    <details>
      <summary>Can I wear glasses in my $name visa photo?</summary>
      <p>Allowed (no glare, no frames covering eyes; safest is without).</p>
    </details>
    <details>
      <summary>How do I take a compliant photo at home?</summary>
      <p>Stand facing a plain wall in bright, even light, keep a neutral expression, and upload the photo to VisaPhotos. The tool measures face position, background, and size against the official rule and tells you exactly what to fix - or produces the compliant photo for you.</p>
    </details>
    <details>
      <summary>What if my photo gets rejected?</summary>
      <p>Run it through the free checker first: it shows pass/fail per rule (head height, eye level, top margin, background). Fix the flagged item, re-check, then download the compliant 300 DPI file or a print sheet.</p>
    </details>
  </div>

  <footer>
    <p><a href="https://xinwuc.github.io/visaphotos-web/">VisaPhotos &mdash; free online visa photo checker</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/us-visa-photo/">US Visa &amp; Passport Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/schengen-visa-photo/">Schengen Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/uk-visa-photo/">UK Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/canada-visa-photo/">Canada Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/japan-visa-photo/">Japan Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/india-visa-photo/">India Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/australia-visa-photo/">Australia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/france-visa-photo/">France Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/germany-visa-photo/">Germany Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/spain-visa-photo/">Spain Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/italy-visa-photo/">Italy Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/south-korea-visa-photo/">South Korea Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/singapore-visa-photo/">Singapore Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/brazil-visa-photo/">Brazil Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/russia-visa-photo/">Russia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/turkey-visa-photo/">Turkey Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/thailand-visa-photo/">Thailand Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/vietnam-visa-photo/">Vietnam Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/indonesia-visa-photo/">Indonesia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/malaysia-visa-photo/">Malaysia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/philippines-visa-photo/">Philippines Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/mexico-visa-photo/">Mexico Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/argentina-visa-photo/">Argentina Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/south-africa-visa-photo/">South Africa Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/uae-visa-photo/">UAE Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/saudi-arabia-visa-photo/">Saudi Arabia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/israel-visa-photo/">Israel Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/new-zealand-visa-photo/">New Zealand Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/ireland-visa-photo/">Ireland Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/netherlands-visa-photo/">Netherlands Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/belgium-visa-photo/">Belgium Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/switzerland-visa-photo/">Switzerland Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/austria-visa-photo/">Austria Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/sweden-visa-photo/">Sweden Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/norway-visa-photo/">Norway Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/denmark-visa-photo/">Denmark Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/finland-visa-photo/">Finland Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/poland-visa-photo/">Poland Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/czech-visa-photo/">Czech Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/hungary-visa-photo/">Hungary Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/greece-visa-photo/">Greece Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/portugal-visa-photo/">Portugal Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/taiwan-visa-photo/">Taiwan Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/hong-kong-visa-photo/">Hong Kong Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/passport-photo-size/">Passport Photo Size</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/pakistan-visa-photo/">Pakistan Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/egypt-visa-photo/">Egypt Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/nigeria-visa-photo/">Nigeria Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/kenya-visa-photo/">Kenya Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/colombia-visa-photo/">Colombia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/chile-visa-photo/">Chile Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/peru-visa-photo/">Peru Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/romania-visa-photo/">Romania Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/bulgaria-visa-photo/">Bulgaria Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/croatia-visa-photo/">Croatia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/serbia-visa-photo/">Serbia Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/morocco-visa-photo/">Morocco Visa Photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/visa-photo/">Visa photo maker &amp; size guide</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/passport-photo-size/">Passport photo sizes by country</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/how-to-take-passport-photo/">How to take a passport photo at home</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/free-passport-photo/">Free passport photo maker</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/print-photo-sheet/">Print a photo sheet at home</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/visa-photo-rejected/">Visa photo rejected? How to fix</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/digital-passport-photo/">Digital photo for online upload</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/passport-vs-visa-photo/">Passport vs visa photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/passport-photo-validity/">How long a passport photo is valid</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/id-vs-passport-photo/">ID photo vs passport photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/where-to-print-visa-photo/">Where to print visa photos</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/dv-lottery-photo/">DV Lottery photo requirements</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/us-passport-photo/">US passport photo</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/green-card-photo/">Green card photo</a></p>
    <p>Sizes derived from the official $name specification.
    Requirements can change by consulate &mdash; always confirm with your visa office.</p>
    <p><a href="https://xinwuc.github.io/visaphotos-web/about/">About</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/contact/">Contact</a> &middot;
    <a href="https://xinwuc.github.io/visaphotos-web/privacy-policy/">Privacy Policy</a> &middot; <a href="https://xinwuc.github.io/visaphotos-web/terms/">Terms of Service</a></p>
  </footer>
</main>
</body>
</html>
EOF

  echo "Generated $slug-visa-photo"
done

echo "Done generating $(echo "${COUNTRIES[@]}" | wc -w | awk '{print $1/2}') country pages"
