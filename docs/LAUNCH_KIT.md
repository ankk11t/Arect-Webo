# Launch Kit — Sharing `arect-webo` With the World

Copy-pasteable metadata and launch posts for GitHub, X (Twitter), LinkedIn, Reddit, and Hacker News.

---

## GitHub Repository Settings
* **Repo Name:** `arect-webo`
* **Description:** `Two-stage AI agent skill pipeline (ARECT + WEBO) for zero-hallucination data auditing, anti-template Design DNA, and full-stack site generation (Vercel/Supabase & PHP/MySQL).`
* **Topics:** `ai-agents`, `agent-skills`, `web-development`, `prompt-engineering`, `supabase`, `php-mysql`, `anti-template`, `gemini`
* **Social Preview:** Convert `assets/social-preview.svg` to PNG (`1280x640`) and upload under **Settings → Social preview**.

---

## X (Twitter) / LinkedIn Thread

**Post 1 (Hook + 20s Demo Video):**
AI-generated websites all have the same two problems:
1. They hallucinate business hours, menus, and reviews.
2. Every single site looks like the same generic template.

So I split my web-building workflow into two specialized AI agent skills—**@arect** (The Architect) and **@webo** (The Engineer)—and used them to ship real local cafe & business sites.

Today I'm open-sourcing the full V2 pipeline. 🧵👇

**Post 2 (How It Works):**
Instead of one bloated prompt, work flows through a strict contract:
• **ARECT V2** audits messy client inputs (menu photos, Maps links, notes), flags discrepancies instead of guessing, and invents a fresh **7-Axis Design DNA** (archetype, font pairing, 70/25/5 palette, section rhythm).
• **WEBO V2** takes that `ARECT_HANDOFF` and ships a complete, mobile-interactive production build with a 5-tab `#admin` panel built in.

**Post 3 (Dual-Stack Portability):**
Every build supports two production tracks:
• **Track A (Agency Cloud):** GitHub + Vercel + one shared Multi-Shop Supabase v3.1 DB (`shop_id` isolation, JSONB toggles, kill-switch & 1-line offboarding).
• **Track B (Client Standalone):** A single Hostinger PHP 8.3+ / MySQL `.zip` with an `install.php` wizard—zero external SaaS lock-in.

**Post 4 (Live Proof + Repo Link):**
Real sites shipped with this pipeline (zero repeated layouts):
• shriramssidducafe.vercel.app
• khaunepalimomos.vercel.app
• diwalichalo.com

MIT Licensed. Plug the `SKILL.md` files into Gemini, Claude Code, Cursor, or Antigravity:
👉 https://github.com/<your-username>/arect-webo

---

## Reddit (`r/GeminiAI`, `r/ClaudeAI`, `r/webdev`, `r/LocalLLaMA`)

**Title:** I split AI web building into two agent skills (Architect + Engineer) to stop template repetition and hallucinated client data — open-sourced the full V2 pipeline

**Body:**
When building websites for local cafes and small businesses using AI, single-prompt workflows kept failing me: they either invented fake opening hours/reviews or cloned the exact same Tailwind layout every time.

I rebuilt the workflow into two decoupled `SKILL.md` agents:
1. **`arect` (Data-First Architect):** Audits raw links/menu photos, flags conflicts as `#admin`-editable instead of hallucinating, and generates a 7-axis **Design DNA Blueprint** (forcing a fresh layout archetype, typography pairing, 70/25/5 color system, and section order every run).
2. **`webo` (Production Engineer):** Consumes the `ARECT_HANDOFF` manifest and outputs a validated build with a 5-tab `#admin` suite (Settings + Section Visibility Toggles, Menu + Per-Dish WebP uploads, Brand Media Slots, YouTube/IG Reels embeds, and Gallery).

It ships cleanly to either a **Multi-Tenant Supabase v3.1 + Vercel** stack (using JSONB `media_slots` so new features require zero SQL migrations) or a **standalone Hostinger PHP 8.3+ / MySQL `.zip`** with a one-click `install.php` setup wizard.

Repo (MIT License, includes SQL schemas & sample handoff): `https://github.com/<your-username>/arect-webo`
Happy to answer questions on the multi-tenant RLS setup or anti-template rules!

---

## Hacker News (`Show HN`)

**Title:** `Show HN: Arect & Webo – Two-stage AI agent skills for zero-hallucination, anti-template websites`

**Top Comment:**
Hi HN! I built this two-stage agent skill pipeline (`arect` + `webo`) while shipping websites for local cafes and small businesses.

Single-prompt site generators tend to hallucinate business data and repeat the same layout skeleton. Separating the process into an auditing/design-DNA architect (`arect`) and a production engineer (`webo`) solved both:
- `arect` outputs a strict `ARECT_HANDOFF` manifest where unverified facts are explicitly marked `[UNVERIFIED]` or `[OMIT]`, alongside a 7-axis non-repeating Design DNA.
- `webo` ships either to a shared multi-tenant Supabase v3.1 backend (`shop_id` RLS isolation + JSONB `media_slots` to avoid schema drift) or to a standalone PHP 8.3+ / MySQL `.zip` with an `install.php` wizard for clients who want full ownership on shared hosting.

Everything is MIT-licensed in plain Markdown/SQL so it works across Gemini, Claude Code, Cursor, or local agent setups. Would love feedback on the architecture and guardrails.
