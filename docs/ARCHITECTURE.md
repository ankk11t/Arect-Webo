# Architecture Overview

Most AI website generators fail in production for three predictable reasons:
1. **Hallucinated Business Facts:** Inventing opening hours, fake testimonials, or placeholder phone numbers.
2. **Visual Template Fatigue:** Generating the exact same SaaS hero + 3-card grid on every build.
3. **Backend Drift:** Spinning up disconnected databases or breaking `#admin` panels with fragile scripts.

`arect` + `webo` solves all three by enforcing a strict **Architect → Engineer** boundary.

---

## The Two-Stage Contract

```text
[Raw Client Inputs]
  (Menu photos, Maps, PDFs, IG, Notes)
          │
          ▼
┌──────────────────────────────┐
│  STAGE 1: ARECT V2           │
│  • Data Audit & Fact Check   │
│  • Conflict Flagging         │
│  • 7-Axis Bespoke Design DNA │
└──────────────┬───────────────┘
               │  ARECT_HANDOFF (Verified Manifest + Design DNA)
               ▼
┌──────────────────────────────┐
│  STAGE 2: WEBO V2            │
│  • Single-Pass Clean Build   │
│  • 5-Tab #admin Suite        │
│  • Retina WebP Compression   │
│  • Track A or Track B Deploy │
└──────────────────────────────┘
```

---

## Dual-Track Deployment Matrix

| Capability | Track A: Cloud Stack (`pro_db`) | Track B: Standalone (`hostinger_admin`) |
| :--- | :--- | :--- |
| **Hosting** | GitHub + Vercel | Hostinger Web Premium (`public_html/`) |
| **Database** | Shared Supabase PostgreSQL v3.1 (`shop_id` isolation) | Dedicated MySQL 8 (`utf8mb4`, PDO prepared statements) |
| **Media Storage** | Supabase Storage (`shop-gallery/<SHOP_ID>/...`, 1-yr cache) | Local `uploads/` (hardened with anti-script `.htaccess`) |
| **Zero-Migration Flexibility** | `site_settings.media_slots` JSONB (slots, embeds, toggles) | `site_settings.media_slots` JSON column |
| **Client Ownership** | Managed agency multi-tenant (includes `is_active` pause & `offboard_shop()`) | 100% client-owned standalone ZIP + `install.php` wizard |
| **Zero-Cost Entry** | Free tier friendly across dozens of local shops | Single shared Hostinger plan hosts multiple domains |

---

## Universal `#admin` Control Suite
Every dynamic build ships with 5 production-ready tabs out of the box—no upfront client photos required:
1. **Settings & Visibility:** Shop metadata, hours, live status override, notice banner, and section show/hide toggles.
2. **Menu & Dish Photos:** Full CRUD, variants JSONB, veg/non-veg flags, Sold Out toggles, per-dish `1200px` WebP uploads, and 1-click verified menu seeding.
3. **Media & Brand Slots:** Live XHR uploader for `favicon`, `logo`, `hero`, `side_photo`, `location_photo`, and `footer_photo` (with automatic old-file cleanup).
4. **YouTube & IG Reels:** Auto-parsing embed manager with lazy-loaded theater modal.
5. **Gallery:** Multi-photo `1600px` WebP uploader with captions.
