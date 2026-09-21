-- Remove Store feature entirely: tables, storage bucket/objects, and policies.
-- The product no longer offers a storefront; SmartBooks is invoicing + inventory only.

DROP POLICY IF EXISTS "store_images_insert" ON storage.objects;
DROP POLICY IF EXISTS "store_images_update" ON storage.objects;
DROP POLICY IF EXISTS "store_images_delete" ON storage.objects;
DROP POLICY IF EXISTS "store_images_select" ON storage.objects;

DELETE FROM storage.objects WHERE bucket_id = 'store-images';
DELETE FROM storage.buckets WHERE id = 'store-images';

DROP TABLE IF EXISTS public.store_order_items CASCADE;
DROP TABLE IF EXISTS public.store_orders CASCADE;
DROP TABLE IF EXISTS public.store_products CASCADE;
DROP TABLE IF EXISTS public.store_settings CASCADE;
