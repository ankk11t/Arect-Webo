-- ============================================================================
-- Per-Shop Onboarding Snippet (Multi-Shop Master Architecture v3.1)
-- Replace <SHOP_ID>, <SHOP_NAME>, and <OWNER_EMAIL> before running.
-- ============================================================================

-- 1. Seed shop row (idempotent)
INSERT INTO public.site_settings (shop_id, shop_name, is_active)
VALUES ('<SHOP_ID>', '<SHOP_NAME>', TRUE)
ON CONFLICT (shop_id) DO NOTHING;

-- 2. Map owner via case-insensitive email lookup
INSERT INTO public.shop_admins (user_id, shop_id, role)
SELECT id, '<SHOP_ID>', 'owner'
FROM auth.users
WHERE LOWER(email) = LOWER('<OWNER_EMAIL>')
ON CONFLICT (user_id, shop_id) DO NOTHING;

-- 3. Re-assert permissions & reload PostgREST schema cache
GRANT SELECT ON public.shop_admins TO authenticated;
NOTIFY pgrst, 'reload schema';

-- 4. Verify mapping succeeded (must return 1 row)
SELECT sa.shop_id, sa.role, u.email
FROM public.shop_admins sa
JOIN auth.users u ON u.id = sa.user_id
WHERE sa.shop_id = '<SHOP_ID>';
