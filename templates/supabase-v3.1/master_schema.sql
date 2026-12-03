-- ============================================================================
-- ARECT + WEBO — Multi-Shop Master Architecture v3.1 (Supabase / PostgreSQL)
-- Clean-slate multi-tenant schema with strict shop_id isolation & JSONB slots
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 1. Shop Admins Mapping (Multi-Tenant Auth)
CREATE TABLE IF NOT EXISTS public.shop_admins (
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    shop_id TEXT NOT NULL,
    role TEXT NOT NULL DEFAULT 'owner',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, shop_id)
);

-- 2. Site Settings (Per-Shop Core Config + Zero-Migration JSONB media_slots)
CREATE TABLE IF NOT EXISTS public.site_settings (
    shop_id TEXT PRIMARY KEY,
    shop_name TEXT NOT NULL,
    tagline TEXT DEFAULT '',
    about_text TEXT DEFAULT '',
    phone TEXT DEFAULT '',
    address TEXT DEFAULT '',
    open_time TEXT DEFAULT '',
    close_time TEXT DEFAULT '',
    status_override TEXT DEFAULT 'auto', -- 'auto' | 'open' | 'closed'
    notice_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    notice_text TEXT DEFAULT '',
    is_active BOOLEAN NOT NULL DEFAULT TRUE, -- Kill-switch / pause screen
    media_slots JSONB NOT NULL DEFAULT '{
        "favicon": null,
        "logo": null,
        "hero": null,
        "side_photo": null,
        "location_photo": null,
        "footer_photo": null,
        "sections_visibility": {},
        "video_embeds": []
    }'::jsonb,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Menu / Catalog Items (Hard cap: 150 items per shop enforced in app/trigger)
CREATE TABLE IF NOT EXISTS public.menu_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    shop_id TEXT NOT NULL REFERENCES public.site_settings(shop_id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    category TEXT NOT NULL DEFAULT 'General',
    price NUMERIC(10, 2) NOT NULL DEFAULT 0,
    variants JSONB NOT NULL DEFAULT '[]'::jsonb,
    description TEXT DEFAULT '',
    image_url TEXT DEFAULT '',
    is_veg BOOLEAN NOT NULL DEFAULT TRUE,
    is_sold_out BOOLEAN NOT NULL DEFAULT FALSE,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_menu_items_shop_id ON public.menu_items(shop_id, sort_order);

-- 4. Gallery Photos (Hard cap: 30 photos per shop enforced in app/trigger)
CREATE TABLE IF NOT EXISTS public.gallery_photos (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    shop_id TEXT NOT NULL REFERENCES public.site_settings(shop_id) ON DELETE CASCADE,
    slot_type TEXT NOT NULL DEFAULT 'gallery',
    storage_path TEXT NOT NULL,
    public_url TEXT NOT NULL,
    caption TEXT DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_gallery_photos_shop_id ON public.gallery_photos(shop_id, created_at DESC);

-- 5. Security Helper: Check if current authenticated user owns target_shop_id
CREATE OR REPLACE FUNCTION public.is_shop_admin(target_shop_id TEXT)
RETURNS BOOLEAN
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.shop_admins
        WHERE user_id = auth.uid()
          AND shop_id = target_shop_id
    );
$$;

-- 6. Lifecycle Helper: 1-Line Shop Wipe (Offboarding)
CREATE OR REPLACE FUNCTION public.offboard_shop(target_shop_id TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    DELETE FROM public.gallery_photos WHERE shop_id = target_shop_id;
    DELETE FROM public.menu_items WHERE shop_id = target_shop_id;
    DELETE FROM public.shop_admins WHERE shop_id = target_shop_id;
    DELETE FROM public.site_settings WHERE shop_id = target_shop_id;
END;
$$;

-- 7. Row Level Security (RLS)
ALTER TABLE public.shop_admins ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.site_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.menu_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gallery_photos ENABLE ROW LEVEL SECURITY;

-- shop_admins policies
DROP POLICY IF EXISTS "Admins read own mappings" ON public.shop_admins;
CREATE POLICY "Admins read own mappings"
    ON public.shop_admins FOR SELECT
    TO authenticated
    USING (user_id = auth.uid());

-- site_settings policies
DROP POLICY IF EXISTS "Public read site_settings" ON public.site_settings;
CREATE POLICY "Public read site_settings"
    ON public.site_settings FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Shop admin update site_settings" ON public.site_settings;
CREATE POLICY "Shop admin update site_settings"
    ON public.site_settings FOR UPDATE
    TO authenticated
    USING (public.is_shop_admin(shop_id))
    WITH CHECK (public.is_shop_admin(shop_id));

-- menu_items policies
DROP POLICY IF EXISTS "Public read menu_items" ON public.menu_items;
CREATE POLICY "Public read menu_items"
    ON public.menu_items FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Shop admin manage menu_items" ON public.menu_items;
CREATE POLICY "Shop admin manage menu_items"
    ON public.menu_items FOR ALL
    TO authenticated
    USING (public.is_shop_admin(shop_id))
    WITH CHECK (public.is_shop_admin(shop_id));

-- gallery_photos policies
DROP POLICY IF EXISTS "Public read gallery_photos" ON public.gallery_photos;
CREATE POLICY "Public read gallery_photos"
    ON public.gallery_photos FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Shop admin manage gallery_photos" ON public.gallery_photos;
CREATE POLICY "Shop admin manage gallery_photos"
    ON public.gallery_photos FOR ALL
    TO authenticated
    USING (public.is_shop_admin(shop_id))
    WITH CHECK (public.is_shop_admin(shop_id));

-- 8. Grants & PostgREST Schema Reload
GRANT SELECT ON public.shop_admins TO authenticated;
GRANT SELECT ON public.site_settings, public.menu_items, public.gallery_photos TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.site_settings, public.menu_items, public.gallery_photos TO authenticated;

NOTIFY pgrst, 'reload schema';
