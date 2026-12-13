---
name: arect-browser-extractor
description: Browser-side data extractor for arect that scrapes live webpages (Google Maps listings, Zomato/Swiggy/Justdial profiles, Instagram/Linktree bios, portfolios, and business pages) into a strict, zero-hallucination ARECT Verified Data Manifest. Use when the user is browsing a page with Gemini in Chrome/browser side-panel or asks to extract, scrape, audit, or pull business/page data from the current tab for arect or webo.
---
# ARECT Browser Extractor

A browser-native extraction skill that reads the active webpage (Google Maps, business directories, social bios, menus, portfolios, or existing sites) and converts visible DOM content into a clean, zero-hallucination `ARECT_EXTRACTED_DATA` payload ready for `arect` and `webo`.

## When to Use

- The user is using Gemini in a browser / Chrome side panel and says "extract this page for arect", "pull data from this listing", or "audit this page to build a website".
- The user wants to bypass blocked shortened links (`share.google/...`, `maps.app.goo.gl/...`) by extracting directly from the open browser tab.
- The user wants structured business facts (name, category, address, hours, phone/WhatsApp, ratings, catalog/menu items, reviews, social links, and visible image URLs) extracted without invention.

## Extraction Workflow

### 1. Audit the Visible Page Context

Scan the active webpage content strictly from what is rendered on the page. Never infer, extrapolate, or invent missing fields.

- **Identity & Category:** Exact business or person name, subtitle/tagline (only if explicitly written on the page), and primary category.
- **Location & Contact:** Full street address, neighborhood/locality, city, PIN/postal code, Google Maps coordinates or Plus Code (if visible), phone numbers, WhatsApp links (`wa.me` / `api.whatsapp.com`), email, and existing website URL.
- **Operating Hours & Live Status:** Day-by-day opening hours, current open/closed badge text, and special holiday notes.
- **Catalog, Menu, or Services:** Every visible item name, category/section header, price (preserving exact currency symbol), unit/portion size, and item description.
- **Social Proof & Highlights:** Star rating, total review count, verified customer review quotes (with reviewer first name and date if shown), and amenity/attribute tags (e.g., "Dine-in", "Takeaway", "Wheelchair accessible").
- **Visual Assets Audit:** Note visible image types on the page (storefront/hero photo, logo, food/product shots, interior gallery) and record direct `https://` image URLs if accessible, or flag slots as `[ADMIN_UPLOAD_SLOT]` when protected/blob URLs cannot be reused directly.

### 2. Handle Multi-Tab / Collapsed Sections

If critical sections on the active page are collapsed or behind tabs (for example, Google Maps **Overview**, **Menu**, **Reviews**, **About** tabs, or "See more" accordions):

1. Extract everything currently visible in the active view first.
2. Explicitly list which page tabs or collapsed sections were not yet opened (e.g., `[UNEXTRACTED_TAB: Menu]`, `[UNEXTRACTED_TAB: Reviews]`) and prompt the user to click that tab and say "continue" so you can merge the new data cleanly.

### 3. Enforce Zero-Hallucination Rules

- Mark any field not explicitly present on the page as `[UNVERIFIED]` or `[OMIT]`.
- Preserve exact spellings, local terms, phone formats, and prices from the page; flag obvious typos or conflicting hours in `flagged_discrepancies`.
- Never copy third-party copyrighted stock text or competitor branding into the client's data manifest.

### 4. Output the `ARECT_EXTRACTED_DATA` Payload

Output a clean, copy-pasteable structured block formatted to feed directly into `arect`:

```yaml
ARECT_EXTRACTED_DATA:
  source_url: "<current page URL or [UNVERIFIED]>"
  page_type: "<google_maps | directory | social_bio | existing_site | menu_page>"
  identity:
    name: "<exact name>"
    tagline: "<exact tagline or [OMIT]>"
    category: "<exact category>"
  location_contact:
    address: "<full visible address or [UNVERIFIED]>"
    locality: "<area/city>"
    phone: "<exact phone or [UNVERIFIED]>"
    whatsapp: "<exact WhatsApp number/link or [UNVERIFIED]>"
    email: "<exact email or [UNVERIFIED]>"
    social_links: ["<exact URLs>"]
  hours:
    status_badge: "<e.g., Open now - Closes 11 PM or [UNVERIFIED]>"
    schedule:
      - "<Day: Hours>"
  catalog_items:
    - section: "<Category>"
      name: "<Item Name>"
      price: "<Exact Price or [UNVERIFIED]>"
      notes: "<Visible description or [OMIT]>"
  social_proof:
    rating: "<e.g., 4.6 (312 reviews) or [UNVERIFIED]>"
    highlights: ["<amenity or highlight tag>"]
    sample_reviews:
      - author: "<Reviewer name>"
        quote: "<Exact verbatim snippet>"
  asset_map:
    logo: "[ADMIN_UPLOAD_SLOT]"
    hero_main: "[ADMIN_UPLOAD_SLOT]"
    gallery_notes: "<Count and subject of photos visible on page>"
  unextracted_tabs: ["<Any unopened tabs like Menu, Reviews, About>"]
  flagged_discrepancies: ["<Any price/hour conflicts or typos noticed>"]
```

### 5. Hand Off to `arect`

Immediately after outputting `ARECT_EXTRACTED_DATA`, ask if the user wants to:

1. Switch tabs on the current page to capture any `[UNEXTRACTED_TAB]` items, or
2. Feed this extracted manifest directly into `arect` to generate the bespoke Design DNA Blueprint and build the site with `webo`.

## Gotchas

- Never guess missing phone numbers, prices, or opening hours when a Google Maps panel only shows partial info.
- Do not extract Google Maps UI chrome (like "Suggest an edit", "Send to your phone", "Directions") as business features.
- Keep `asset_map` slots mapped to `[ADMIN_UPLOAD_SLOT]` by default for hotlink-protected Google/Instagram image URLs so `webo` builds a clean `#admin` Media Manager without broken links.
