# Quickstart Guide

Load `skills/arect/SKILL.md` and `skills/webo/SKILL.md` into your preferred AI agent environment to run the two-stage pipeline.

---

## 1. Gemini Skills / Google AI Studio / Antigravity
1. Create two skills (or system instruction presets):
   * **`arect`** → Paste the contents of `skills/arect/SKILL.md`
   * **`webo`** → Paste the contents of `skills/webo/SKILL.md`
2. **Stage 1 (Architect):** Invoke `@arect` with raw business links, menu photos, PDFs, or rough notes:
   > *"Audit this business data and generate an `ARECT_HANDOFF` blueprint for `pro_db` (or `hostinger_admin`): [paste links/notes]"*
3. **Stage 2 (Engineer):** Pass the verified `ARECT_HANDOFF` directly to `@webo`:
   > *"Build the complete production files from this `ARECT_HANDOFF`."*

---

## 2. Claude Code / Cursor / Windsurf
1. Copy the `skills/` folder into your project root (or `.cursor/rules/` / `.claude/skills/`).
2. Reference `@skills/arect/SKILL.md` in your first prompt to produce `ARECT_HANDOFF.yaml`.
3. Reference `@skills/webo/SKILL.md` in your second prompt to generate the production build.

---

## 3. Deploying Track A (Vercel + Multi-Shop Supabase v3.1)
1. Run `templates/supabase-v3.1/master_schema.sql` **once** in your Supabase SQL Editor.
2. Create a public Storage bucket named `shop-gallery`.
3. For every new client shop, fill in and run `templates/supabase-v3.1/onboard_shop.sql`.
4. Push the generated `index.html` to GitHub and deploy on Vercel.
5. Visit `https://your-site.vercel.app/#admin` to upload logos, hero/footer photos, dish photos, and YouTube/Instagram Reels.

---

## 4. Deploying Track B (Hostinger Web Premium — PHP 8.3+ + MySQL)
1. Ask `@webo` to build for **`hostinger_admin`**.
2. Upload the generated 5-file `.zip` into `public_html/` via Hostinger hPanel File Manager and extract it.
3. Open `https://yourdomain.com/install.php`, enter your hPanel MySQL credentials + Admin email/password, and click **Install**.
4. Click **Delete `install.php` Now** once setup finishes. Your client now owns a 100% standalone dynamic site with zero external SaaS dependencies.
