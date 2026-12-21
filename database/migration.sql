-- Minimal migration for reliable, idempotent PDF product import tracking.
-- Safe to run multiple times. Does not drop, recreate, or alter existing columns.

ALTER TABLE public.products
  ADD COLUMN IF NOT EXISTS import_ref TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS products_import_ref_key
  ON public.products (import_ref)
  WHERE import_ref IS NOT NULL;
