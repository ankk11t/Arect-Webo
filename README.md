<p align="center">
  <img src="assets/social-preview.svg" alt="ARECT + WEBO Banner" width="100%"/>
</p>

<h1 align="center">ARECT + WEBO (V2)</h1>

<p align="center">
  <strong>Anti-Template, Zero-Hallucination AI Web Engineering Pipeline</strong><br/>
  Turn messy business links, menu photos, and notes into verified data manifests and bespoke, zero-migration production websites—deployable to <strong>Vercel + Supabase</strong> or standalone <strong>Hostinger PHP 8.3+ / MySQL</strong>.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="MIT License"></a>
  <img src="https://img.shields.io/badge/Version-2.0.0-emerald.svg" alt="Version 2.0">
  <img src="https://img.shields.io/badge/Track%20A-Vercel%20%2B%20Supabase%20v3.1-38BDF8.svg" alt="Track A">
  <img src="https://img.shields.io/badge/Track%20B-Hostinger%20PHP%208.3%20%2B%20MySQL-34D399.svg" alt="Track B">
</p>

---

## Why This Exists

Most AI website builders break down in real client work for three reasons:
1. **Hallucinated Business Facts:** Inventing fake phone numbers, opening hours, prices, or filler reviews.
2. **Template Fatigue:** Producing the same generic hero + 3-card layout on every single build.
3. **Fragile Admin & Backend Drift:** Breaking `#admin` panels on load or spinning up separate, unmaintainable databases per client.

**ARECT + WEBO** fixes this by splitting the workflow into two specialized, battle-tested agent skills connected by a strict **`ARECT_HANDOFF`** contract.

---

## How the Two-Stage Pipeline Works

1. **`@arect` (The Bespoke Architect — `skills/arect/SKILL.md`)**
   * Audits raw inputs (menu photos, PDFs, Google Maps, Zomato/Swiggy, Instagram, notes) and flags conflicts instead of guessing.
   * Runs a **7-Axis Bespoke Design Independence Engine** (spatial archetype, top-only nav placement, fresh Google Fonts pairing `>= 3.2x` scale, 70/25/5 domain-native color system, non-colliding sticky transitions, subtle rotation/pure-CSS textures, and Retina-safe media framing).
   * Outputs a structured **`ARECT_HANDOFF`** manifest.
2. **`@webo` (The Production Engineer — `skills/webo/SKILL.md`)**
   * Consumes `ARECT_HANDOFF` and ships a validated, single-pass production build.
   * Includes a **5-Tab `#admin` Control Suite** from build #1 (Settings + Section Visibility Toggles, Menu + Per-Dish `1200px` WebP uploader, Brand Media Slots, YouTube + Instagram Reels embeds, and Gallery).
   * Deploys cleanly to **Track A (Multi-Shop Master Supabase v3.1 + Vercel)** or **Track B (Standalone Hostinger PHP 8.3+ / MySQL `.zip` + `install.php`)**.

---

## Live Production Showcase

Every site below was engineered through this pipeline with an independent layout, typography pairing, and color system:

| Project | Live URL | Stack |
| :--- | :--- | :--- |
| **Shri Ram's Siddu Cafe** | [shriramssidducafe.vercel.app](https://shriramssidducafe.vercel.app) | Track A (Vercel + Supabase) |
| **Khau Nepali Momos** | [khaunepalimomos.vercel.app](https://khaunepalimomos.vercel.app) | Track A (Vercel + Supabase) |
| **Diwali Chalo** | [diwalichalo.com](https://diwalichalo.com) | Track A (Vercel) |

> *Tip: Replace this note with a 20-second screen recording GIF showing Raw Input → `ARECT_HANDOFF` → Live `#admin` site.*

---

## Repository Structure

```text
arect-webo/
├── README.md                  # Overview, live showcase & quickstart
├── LICENSE                    # MIT License
├── skills/
│   ├── arect/SKILL.md         # V2 Data-First Website Architect & Design DNA Engine
│   └── webo/SKILL.md          # V2 Bespoke Production Web Engineer
├── templates/
│   ├── supabase-v3.1/         # Clean-slate Multi-Shop SQL schema + onboarding snippet
│   └── hostinger-php8/        # Standalone MySQL schema + LiteSpeed .htaccess
├── examples/
│   └── ARECT_HANDOFF.yaml     # Sample verified data manifest + Design DNA blueprint
├── assets/
│   └── social-preview.svg     # 1280x640 GitHub Social Preview banner
└── docs/
    ├── QUICKSTART.md          # Setup for Gemini, Antigravity, Claude Code & Cursor
    ├── ARCHITECTURE.md        # Dual-track breakdown & #admin control suite specs
    └── LAUNCH_KIT.md          # Ready-to-use X, LinkedIn, Reddit & Show HN posts
```

---

## 30-Second Quickstart

1. **Load both skills** (`skills/arect/SKILL.md` and `skills/webo/SKILL.md`) into **Gemini Skills**, **Google AI Studio**, **Antigravity**, **Claude Code**, or **Cursor**.
2. **Run `@arect`** with your client's raw links, menu photos, or notes to generate an `ARECT_HANDOFF`.
3. **Run `@webo`** with that `ARECT_HANDOFF` and choose your target:
   * `pro_db` → Multi-Shop Vercel + Supabase v3.1 (`templates/supabase-v3.1/`)
   * `hostinger_admin` → Standalone PHP 8.3+ / MySQL ZIP (`templates/hostinger-php8/`)

See [`docs/QUICKSTART.md`](docs/QUICKSTART.md) for full deployment commands and [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the technical deep dive.

---

## Author & License

Built by **Ankit Kumar** ([linktr.ee/ankk11t](https://linktr.ee/ankk11t)).  
Released under the [MIT License](LICENSE).
