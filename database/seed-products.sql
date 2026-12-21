-- Updated seed script for Book 11.pdf using the new 4-table Supabase structure:
--   1. public.products (id, name, category, import_ref, display_order, created_at, updated_at)
--   2. public.product_images (id, product_id, image_url, alt_text, is_primary, sort_order, created_at)
--   3. public.product_keywords (id, product_id, keyword, keyword_type, sort_order, created_at)
--   4. public.product_details (id, product_id, detail_key, detail_value, sort_order, created_at)
--
-- Idempotent: safe to rerun in the Supabase Dashboard SQL Editor without creating duplicates.
-- Keywords are stored ONLY in public.product_keywords (keyword_type: primary | new).
-- Never stores keywords in public.product_details.

BEGIN;

DO $$
DECLARE
  v_product_id public.products.id%TYPE;
BEGIN

  -- book11-item-001 (#1): Dental Kit (1 Anchor + 1)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-001' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dental Kit (1 Anchor + 1)', 'Hotel Guest Amenities', 'book11-item-001', 1)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dental Kit (1 Anchor + 1)', category = 'Hotel Guest Amenities', display_order = 1, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797619638/Hotel_Dental_Kit_Features.png', 'Dental Kit (1 Anchor + 1)', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797619638/Minimal_Hotel_Dental_Kit_Product_Photo.png', 'Dental Kit (1 Anchor + 1) - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Dental Kit', 'primary', 0),
    (v_product_id, 'Hotel Dental Kit', 'new', 1),
    (v_product_id, 'Hotel Guest Dental Kit', 'new', 2),
    (v_product_id, 'Disposable Hotel Dental Kit', 'new', 3),
    (v_product_id, 'Hotel Toothbrush & Toothpaste Kit', 'new', 4),
    (v_product_id, 'Anchor Hotel Dental Kit', 'new', 5),
    (v_product_id, 'Hotel Guest Room Dental Kit', 'new', 6),
    (v_product_id, 'Hotel Amenity Dental Kit', 'new', 7),
    (v_product_id, 'Travel Dental Kit', 'new', 8),
    (v_product_id, 'Single Use Dental Kit', 'new', 9),
    (v_product_id, 'Hotel Oral Care Kit', 'new', 10);
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Minimum Order Quantity', '1000 pies', 0),
    (v_product_id, 'Usage Type', 'Disposable', 1);

  -- book11-item-002 (#2): Dental Kit (1 Anchor - 2)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-002' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dental Kit (1 Anchor - 2)', 'Hotel Guest Amenities', 'book11-item-002', 2)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dental Kit (1 Anchor - 2)', category = 'Hotel Guest Amenities', display_order = 2, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797623302/Gemini_Generated_Image_56f82420c0cad1da.png', 'Dental Kit (1 Anchor - 2)', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797623303/Gemini_Generated_Image_55e826bbb45dc8e5.png', 'Dental Kit (1 Anchor - 2) - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797623303/Gemini_Generated_Image_42346b2793806594.png', 'Dental Kit (1 Anchor - 2) - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Dental Kit', 'new', 0),
    (v_product_id, 'Hotel Dental Kit with 2 Toothbrush', 'new', 1),
    (v_product_id, 'Hotel Dental Kit 2 Brush 1 Paste', 'new', 2),
    (v_product_id, 'Hotel Guest Dental Kit', 'new', 3),
    (v_product_id, 'Dental Kit for Hotels', 'new', 4),
    (v_product_id, 'Hotel Amenities Dental Kit', 'new', 5),
    (v_product_id, 'Hotel Toothbrush and Toothpaste Kit', 'new', 6),
    (v_product_id, 'Disposable Hotel Dental Kit', 'new', 7),
    (v_product_id, 'Hotel Dental Kit with Anchor Toothpaste', 'new', 8),
    (v_product_id, 'Hotel Dental Kit Wholesale', 'new', 9);

  -- book11-item-003 (#3): Shaving Kit
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-003' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shaving Kit', 'Hotel Guest Amenities', 'book11-item-003', 3)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shaving Kit', category = 'Hotel Guest Amenities', display_order = 3, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797621187/Gemini_Generated_Image_826e4d9d0e73c4f4.png', 'Shaving Kit', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797621187/Hotel_Shaving_Kit_Product_Set.png', 'Shaving Kit - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797621187/Gemini_Generated_Image_274ce466db25cfbf.png', 'Shaving Kit - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Disposable Shaving Kit', 'primary', 0),
    (v_product_id, 'Hotel Shaving Kit', 'new', 1),
    (v_product_id, 'Shaving Kit for Hotels', 'new', 2),
    (v_product_id, 'Hotel Guest Shaving Kit', 'new', 3),
    (v_product_id, 'Disposable Shaving Kit for Hotels', 'new', 4),
    (v_product_id, 'Hotel Razor and Shaving Gel Kit', 'new', 5),
    (v_product_id, 'Hotel Amenities Shaving Kit', 'new', 6),
    (v_product_id, 'Hotel Shaving Kit Wholesale', 'new', 7),
    (v_product_id, 'Hotel Shaving Kit Supplier India', 'new', 8),
    (v_product_id, 'Hotel Shaving Kit Manufacturer India', 'new', 9),
    (v_product_id, 'Shaving Kit for Hotel Guest Amenities', 'new', 10);

  -- book11-item-004 (#4): Comb Butter Paper
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-004' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Comb Butter Paper', 'Hotel Guest Amenities', 'book11-item-004', 4)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Comb Butter Paper', category = 'Hotel Guest Amenities', display_order = 4, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656025/Gemini_Generated_Image_fe57304afe8ba2d8.png', 'Comb Butter Paper', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656025/Gemini_Generated_Image_5c462072d78b0ce8.png', 'Comb Butter Paper - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656025/Gemini_Generated_Image_6902a5abb6a9bca9.png', 'Comb Butter Paper - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Bathroom Amenities Eco Friendly Butter Paper Pack', 'primary', 0),
    (v_product_id, 'Comb in Butter Paper', 'new', 1),
    (v_product_id, 'Hotel Guest Comb', 'new', 2),
    (v_product_id, 'Hotel Hair Comb', 'new', 3),
    (v_product_id, 'Hotel Comb in Paper Wrapper', 'new', 4),
    (v_product_id, 'Hotel Guest Room Comb', 'new', 5),
    (v_product_id, 'Hair Comb for Hotel Guests', 'new', 6),
    (v_product_id, 'Individually Packed Hotel Comb', 'new', 7),
    (v_product_id, 'Hotel Amenities Comb', 'new', 8),
    (v_product_id, 'Plastic Hair Comb for Hotels', 'new', 9),
    (v_product_id, 'Guest Toiletry Comb', 'new', 10);

  -- book11-item-005 (#5): Guest Kit
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-005' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Guest Kit', 'Hotel Guest Amenities', 'book11-item-005', 5)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Guest Kit', category = 'Hotel Guest Amenities', display_order = 5, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797622601/Gemini_Generated_Image_9754194143c6d470.png', 'Guest Kit', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797622601/Gemini_Generated_Image_3375316ed1f80df9.png', 'Guest Kit - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Guest Amenity Kit-Wedding Guest Kit', 'primary', 0),
    (v_product_id, 'Traveling Amenity Kit', 'primary', 1),
    (v_product_id, 'Hotel Guest Amenity Kit', 'primary', 2),
    (v_product_id, 'Patient Welcome Morning Kit', 'primary', 3),
    (v_product_id, 'Guest Amenity Kit-Wedding Guest Kit', 'primary', 4),
    (v_product_id, 'Wedding Guest Kit With Bride & Groom Logo Printing', 'primary', 5),
    (v_product_id, 'Hotel Guest Toiletries Kit', 'new', 6),
    (v_product_id, 'Hotel Guest Grooming Kit', 'new', 7),
    (v_product_id, 'Hotel Room Amenities Kit', 'new', 8),
    (v_product_id, 'Hotel Bathing Kit', 'new', 9),
    (v_product_id, 'Hotel Bath Kit', 'new', 10),
    (v_product_id, 'Hotel Personal Care Kit', 'new', 11),
    (v_product_id, 'Hotel Bathroom Amenities Kit', 'new', 12),
    (v_product_id, 'Customized Hotel Amenities Kit', 'new', 13),
    (v_product_id, 'Hotel Guest Room Amenity Kit', 'new', 14),
    (v_product_id, 'Hotel Guest Welcome Kit', 'new', 15);

  -- book11-item-006 (#6): Medi Kit
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-006' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Medi Kit', 'Hotel Guest Amenities', 'book11-item-006', 6)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Medi Kit', category = 'Hotel Guest Amenities', display_order = 6, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797683592/Gemini_Generated_Image_940bd2be078b4172.png', 'Medi Kit', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797624256/Gemini_Generated_Image_1630c72faddf8418.png', 'Medi Kit - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797624256/Gemini_Generated_Image_2602517cb1aeb553.png', 'Medi Kit - Image 3', false, 2),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797624257/Gemini_Generated_Image_bb182ed7393e8957.png', 'Medi Kit - Image 4', false, 3);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel First Aid Kit', 'primary', 0),
    (v_product_id, 'Medi Kit for Hotel', 'primary', 1),
    (v_product_id, 'Hotel Guest First Aid Kit', 'primary', 2),
    (v_product_id, 'Mini First Aid Kit', 'primary', 3),
    (v_product_id, 'Hotel Emergency Care Kit', 'primary', 4),
    (v_product_id, 'First Aid Kit for Hotels', 'primary', 5),
    (v_product_id, 'Hotel Guest Care Kit', 'primary', 6),
    (v_product_id, 'Travel First Aid Kit', 'primary', 7),
    (v_product_id, 'Portable First Aid Kit', 'primary', 8),
    (v_product_id, 'Hotel First Aid Box', 'primary', 9);

  -- book11-item-007 (#7): Sewing Kit
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-007' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Sewing Kit', 'Hotel Guest Amenities', 'book11-item-007', 7)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Sewing Kit', category = 'Hotel Guest Amenities', display_order = 7, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797651229/Gemini_Generated_Image_e7e5820d82847c0f.png', 'Sewing Kit', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797651230/Gemini_Generated_Image_b83ad83b12b81c3c.png', 'Sewing Kit - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797651230/Gemini_Generated_Image_287cc1a7210161c9.png', 'Sewing Kit - Image 3', false, 2),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797651232/Gemini_Generated_Image_5a3954261ec47b33.png', 'Sewing Kit - Image 4', false, 3);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Sewing Kit', 'primary', 0),
    (v_product_id, 'Sewing Kit for Hotels', 'primary', 1),
    (v_product_id, 'Hotel Guest Sewing Kit', 'primary', 2),
    (v_product_id, 'Hotel Room Sewing Kit', 'primary', 3),
    (v_product_id, 'Hotel Amenities Sewing Kit', 'primary', 4),
    (v_product_id, 'Travel Sewing Kit', 'primary', 5),
    (v_product_id, 'Mini Sewing Kit', 'primary', 6),
    (v_product_id, 'Disposable Hotel Sewing Kit', 'primary', 7),
    (v_product_id, 'Hotel Sewing Kit Wholesale', 'primary', 8),
    (v_product_id, 'Hotel Sewing Kit Supplier India', 'primary', 9);

  -- book11-item-008 (#8): Shower Cap
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-008' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shower Cap', 'Hotel Guest Amenities', 'book11-item-008', 8)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shower Cap', category = 'Hotel Guest Amenities', display_order = 8, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656882/Gemini_Generated_Image_6b2e162f4886a556.png', 'Shower Cap', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656883/Gemini_Generated_Image_846ca526d0b62d51.png', 'Shower Cap - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656889/Gemini_Generated_Image_a204bcd10f81c0ef.png', 'Shower Cap - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Disposable Shower Cap', 'primary', 0),
    (v_product_id, 'Hotel Shower Cap', 'primary', 1),
    (v_product_id, 'Hotel Disposable Shower Cap', 'primary', 2),
    (v_product_id, 'Shower Cap for Hotels', 'primary', 3),
    (v_product_id, 'Plastic Shower Cap', 'primary', 4),
    (v_product_id, 'Hotel Guest Shower Cap', 'primary', 5),
    (v_product_id, 'Shower Cap with Paper Pouch', 'primary', 6),
    (v_product_id, 'Shower Cap Butter Paper With Branding', 'primary', 7),
    (v_product_id, 'Waterproof Shower Cap', 'primary', 8),
    (v_product_id, 'Disposable Bathing Cap', 'primary', 9);

  -- book11-item-009 (#9): Hotel Soap W 10 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-009' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 10 g', 'Hotel Guest Amenities', 'book11-item-009', 9)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 10 g', category = 'Hotel Guest Amenities', display_order = 9, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797657763/Gemini_Generated_Image_e240a4b6a2727cf5.png', 'Hotel Soap W 10 g', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797657759/Gemini_Generated_Image_5feb3ffc0cf4afac.png', 'Hotel Soap W 10 g - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797657755/Gemini_Generated_Image_f72a2ad9aa1132f5.png', 'Hotel Soap W 10 g - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Soap 10gm', 'primary', 0),
    (v_product_id, '10g Hotel Bath Soap', 'primary', 1),
    (v_product_id, 'Hotel Guest Soap', 'primary', 2),
    (v_product_id, 'Hotel Mini Soap', 'primary', 3),
    (v_product_id, 'Hotel Bathing Soap', 'primary', 4),
    (v_product_id, 'Small Hotel Soap', 'primary', 5),
    (v_product_id, 'Hotel Amenities Soap', 'primary', 6),
    (v_product_id, 'Hotel Soap 10 Gram', 'primary', 7),
    (v_product_id, 'Mini Guest Bath Soap', 'primary', 8),
    (v_product_id, 'Hotel Soap Wholesale', 'primary', 9);

  -- book11-item-010 (#10): Hotel Soap W 12 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-010' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 12 g', 'Hotel Guest Amenities', 'book11-item-010', 10)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 12 g', category = 'Hotel Guest Amenities', display_order = 10, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658203/Gemini_Generated_Image_0c68b75360d549e0.png', 'Hotel Soap W 12 g', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658205/Gemini_Generated_Image_a72e65dd577c93ba.png', 'Hotel Soap W 12 g - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658206/Gemini_Generated_Image_34c75e453bba6933.png', 'Hotel Soap W 12 g - Image 3', false, 2),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658206/Gemini_Generated_Image_fd37ce33f75dd5f5.png', 'Hotel Soap W 12 g - Image 4', false, 3);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Soap 12gm', 'primary', 0),
    (v_product_id, '12g Hotel Bath Soap', 'primary', 1),
    (v_product_id, '12 Gram Hotel Soap', 'primary', 2),
    (v_product_id, 'Hotel Guest Soap 12gm', 'primary', 3),
    (v_product_id, 'Mini Hotel Soap 12g', 'primary', 4),
    (v_product_id, 'Hotel Toilet Soap', 'primary', 5),
    (v_product_id, 'Hotel Bathing Soap', 'primary', 6),
    (v_product_id, 'Hotel Amenities Soap', 'primary', 7),
    (v_product_id, 'Small Hotel Guest Soap', 'primary', 8),
    (v_product_id, '12gm Hotel Soap Wholesale', 'primary', 9);

  -- book11-item-011 (#11): Hotel Soap W 15 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-011' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 15 g', 'Hotel Guest Amenities', 'book11-item-011', 11)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 15 g', category = 'Hotel Guest Amenities', display_order = 11, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658668/Gemini_Generated_Image_763e09d0f280abd6.png', 'Hotel Soap W 15 g', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658669/Gemini_Generated_Image_8d3ac753d6054ab8.png', 'Hotel Soap W 15 g - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658670/Gemini_Generated_Image_0291ee3e26fd1519.png', 'Hotel Soap W 15 g - Image 3', false, 2),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797658664/Gemini_Generated_Image_819c369d1483bd9b.png', 'Hotel Soap W 15 g - Image 4', false, 3);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Soap 15gm', 'primary', 0),
    (v_product_id, '15g Hotel Bath Soap', 'primary', 1),
    (v_product_id, '15gm Hotel Guest Soap', 'primary', 2),
    (v_product_id, 'Round Hotel Soap 15gm', 'primary', 3),
    (v_product_id, 'Hotel Mini Soap 15g', 'primary', 4),
    (v_product_id, 'Hotel Toiletry Soap', 'primary', 5),
    (v_product_id, 'Hotel Guest Bath Soap', 'primary', 6),
    (v_product_id, 'Small Hotel Bathing Soap', 'primary', 7),
    (v_product_id, 'Hotel Soap Flow Wrap', 'primary', 8),
    (v_product_id, '15gm Hotel Soap Wholesale', 'primary', 9);

  -- book11-item-012 (#12): Hotel Soap W 20 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-012' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 20 g', 'Hotel Guest Amenities', 'book11-item-012', 12)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 20 g', category = 'Hotel Guest Amenities', display_order = 12, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797659337/Gemini_Generated_Image_5f13d52d62d5836d.png', 'Hotel Soap W 20 g', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797659339/Gemini_Generated_Image_c3cdb837918fdcf6.png', 'Hotel Soap W 20 g - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797659338/Gemini_Generated_Image_79bb6aa42b6b7a23.png', 'Hotel Soap W 20 g - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Soap 20gm', 'primary', 0),
    (v_product_id, '20g Hotel Bath Soap', 'primary', 1),
    (v_product_id, '20gm Hotel Guest Soap', 'primary', 2),
    (v_product_id, 'Hotel Guest Soap 20g', 'primary', 3),
    (v_product_id, '20 Gram Hotel Soap', 'primary', 4),
    (v_product_id, 'Mini Hotel Bath Soap', 'primary', 5),
    (v_product_id, 'Hotel Toiletry Soap', 'primary', 6),
    (v_product_id, 'Hotel Amenities Soap', 'primary', 7),
    (v_product_id, '20gm Hotel Soap Wholesale', 'primary', 8),
    (v_product_id, 'Hotel Soap Supplier India', 'primary', 9);

  -- book11-item-013 (#13): Shampoo 20 ml
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-013' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shampoo 20 ml', 'Hotel Guest Amenities', 'book11-item-013', 13)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shampoo 20 ml', category = 'Hotel Guest Amenities', display_order = 13, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671191/Gemini_Generated_Image_0fb85f29094595ba.png', 'Shampoo 20 ml', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671192/Gemini_Generated_Image_fb228e93dda3e03a.png', 'Shampoo 20 ml - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Shampoo 20ml', 'primary', 0),
    (v_product_id, '20ml Hotel Hair Shampoo', 'primary', 1),
    (v_product_id, 'Hotel Guest Shampoo', 'primary', 2),
    (v_product_id, 'Shampoo for Hotels', 'primary', 3),
    (v_product_id, 'Hotel Shampoo Bottle 20ml', 'primary', 4),
    (v_product_id, 'Hotel Toiletries Shampoo', 'primary', 5),
    (v_product_id, 'Hotel Amenities Shampoo', 'primary', 6),
    (v_product_id, 'Mini Hotel Shampoo Bottle', 'primary', 7),
    (v_product_id, 'Hotel Shampoo Supplier India', 'primary', 8),
    (v_product_id, 'Hotel Shampoo Wholesale', 'primary', 9);

  -- book11-item-014 (#14): Shower Gel 20 ml
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-014' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shower Gel 20 ml', 'Hotel Guest Amenities', 'book11-item-014', 14)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shower Gel 20 ml', category = 'Hotel Guest Amenities', display_order = 14, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671486/Gemini_Generated_Image_0c7ce55a4ce35258.png', 'Shower Gel 20 ml', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671487/Gemini_Generated_Image_e2b8a8e08c1d33e0.png', 'Shower Gel 20 ml - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671543/Gemini_Generated_Image_3a6131d0c8b15b11.png', 'Shower Gel 20 ml - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Shower Gel', 'primary', 0),
    (v_product_id, 'Hotel Shower Gel 20ml', 'primary', 1),
    (v_product_id, 'Shower Gel for Hotels', 'primary', 2),
    (v_product_id, '20ml Hotel Shower Gel Bottle', 'primary', 3),
    (v_product_id, 'Hotel Guest Shower Gel', 'primary', 4),
    (v_product_id, 'Hotel Body Wash', 'primary', 5),
    (v_product_id, 'Hotel Body Wash 20ml', 'primary', 6),
    (v_product_id, 'Mini Shower Gel Bottle', 'primary', 7),
    (v_product_id, 'Hotel Toiletries Shower Gel', 'primary', 8),
    (v_product_id, 'Hotel Shower Gel Wholesale', 'primary', 9);

  -- book11-item-015 (#15): Body Lotion 20 ml
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-015' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Body Lotion 20 ml', 'Hotel Guest Amenities', 'book11-item-015', 15)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Body Lotion 20 ml', category = 'Hotel Guest Amenities', display_order = 15, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671752/Gemini_Generated_Image_95dae70c642949f3.png', 'Body Lotion 20 ml', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671752/Gemini_Generated_Image_d84c1fb7f52b6b22.png', 'Body Lotion 20 ml - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797671790/Gemini_Generated_Image_dff455350fe4a8c1.png', 'Body Lotion 20 ml - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Body Lotion 20ml', 'primary', 0),
    (v_product_id, 'Hotel Body Lotion', 'primary', 1),
    (v_product_id, 'Body Lotion for Hotels', 'primary', 2),
    (v_product_id, '20ml Hotel Guest Body Lotion', 'primary', 3),
    (v_product_id, 'Hotel Guest Lotion', 'primary', 4),
    (v_product_id, 'Hotel Amenities Body Lotion', 'primary', 5),
    (v_product_id, 'Mini Body Lotion Bottle', 'primary', 6),
    (v_product_id, 'Hotel Toiletries Body Lotion', 'primary', 7),
    (v_product_id, 'Travel Size Body Lotion 20ml', 'primary', 8),
    (v_product_id, 'Hotel Body Lotion Wholesale', 'primary', 9);

  -- book11-item-017 (#16): Shampoo 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-017' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shampoo 5L x 2', 'Hotel Guest Amenities', 'book11-item-017', 16)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shampoo 5L x 2', category = 'Hotel Guest Amenities', display_order = 16, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797683723/WhatsApp_Image_2026-12-19_at_4.14.25_PM.jpg', 'Shampoo 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Shampoo 5 Litre', 'primary', 0),
    (v_product_id, 'Bulk Hotel Shampoo', 'primary', 1),
    (v_product_id, 'Hotel Shampoo 5L Pack', 'primary', 2),
    (v_product_id, 'Shampoo for Hotels', 'primary', 3),
    (v_product_id, 'Hotel Shampoo Refill', 'primary', 4),
    (v_product_id, '5L Shampoo Can', 'primary', 5),
    (v_product_id, 'Commercial Shampoo 5 Litre', 'primary', 6),
    (v_product_id, 'Hotel Dispenser Shampoo', 'primary', 7),
    (v_product_id, 'Salon Shampoo 5 Litre', 'primary', 8),
    (v_product_id, 'Professional Hair Shampoo 5L', 'primary', 9),
    (v_product_id, 'Hotel Guest Shampoo Bulk', 'primary', 10),
    (v_product_id, 'Shampoo Refill Can 5L', 'primary', 11),
    (v_product_id, 'Hotel Toiletries Shampoo', 'primary', 12),
    (v_product_id, 'Hotel Shampoo Wholesale', 'primary', 13),
    (v_product_id, 'Bulk Shampoo Supplier India', 'primary', 14);

  -- book11-item-018 (#17): Shower Gel 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-018' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shower Gel 5L x 2', 'Hotel Guest Amenities', 'book11-item-018', 17)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shower Gel 5L x 2', category = 'Hotel Guest Amenities', display_order = 17, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797683720/WhatsApp_Image_2026-12-19_at_4.14.26_PM.jpg', 'Shower Gel 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Shower Gel 5 Litre', 'primary', 0),
    (v_product_id, 'Shower Gel 5L', 'primary', 1),
    (v_product_id, 'Hotel Body Wash 5L', 'primary', 2),
    (v_product_id, 'Bulk Shower Gel', 'primary', 3),
    (v_product_id, 'Shower Gel for Hotels', 'primary', 4),
    (v_product_id, 'Commercial Shower Gel', 'primary', 5),
    (v_product_id, 'Hotel Shower Gel Refill', 'primary', 6),
    (v_product_id, 'Shower Gel 10 Litre', 'primary', 7),
    (v_product_id, 'Hotel Dispenser Shower Gel', 'primary', 8),
    (v_product_id, 'Body Wash for Hotels', 'primary', 9),
    (v_product_id, 'Shower Gel Wholesale India', 'primary', 10),
    (v_product_id, '5L Body Wash Refill', 'primary', 11),
    (v_product_id, 'Hotel Guest Body Wash', 'primary', 12),
    (v_product_id, 'Resort Shower Gel', 'primary', 13),
    (v_product_id, 'Liquid Body Wash 5 Litre', 'primary', 14);

  -- book11-item-019 (#18): Body Lotion 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-019' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Body Lotion 5L x 2', 'Hotel Guest Amenities', 'book11-item-019', 18)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Body Lotion 5L x 2', category = 'Hotel Guest Amenities', display_order = 18, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-020 (#19): Conditioner 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-020' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Conditioner 5L x 2', 'Hotel Guest Amenities', 'book11-item-020', 19)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Conditioner 5L x 2', category = 'Hotel Guest Amenities', display_order = 19, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-021 (#20): Rani Glass Cleaner 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-021' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Glass Cleaner 5L x 2', 'Hotel Guest Amenities', 'book11-item-021', 20)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Glass Cleaner 5L x 2', category = 'Hotel Guest Amenities', display_order = 20, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797675209/Gemini_Generated_Image_f64a6c55b611e6d3.png', 'Rani Glass Cleaner 5L x 2', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797675352/Gemini_Generated_Image_4f06a6f29dc78c5b.png', 'Rani Glass Cleaner 5L x 2 - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Glass Cleaner Liquid', 'primary', 0),
    (v_product_id, 'Glass Cleaner 5 Litre', 'primary', 1),
    (v_product_id, 'Glass Cleaning Liquid', 'primary', 2),
    (v_product_id, 'Glass Cleaning Chemical', 'primary', 3),
    (v_product_id, 'Commercial Glass Cleaner', 'primary', 4),
    (v_product_id, 'Window Glass Cleaner', 'primary', 5),
    (v_product_id, 'Mirror Cleaner Liquid', 'primary', 6),
    (v_product_id, 'Hotel Glass Cleaner', 'primary', 7),
    (v_product_id, 'Blue Glass Cleaner', 'primary', 8),
    (v_product_id, 'Glass Cleaner Wholesale', 'primary', 9);

  -- book11-item-022 (#21): Rani Dishwash 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-022' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Dishwash 5L x 2', 'Hotel Guest Amenities', 'book11-item-022', 21)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Dishwash 5L x 2', category = 'Hotel Guest Amenities', display_order = 21, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797675755/Gemini_Generated_Image_c449060cf22d4daf.png', 'Rani Dishwash 5L x 2', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797675883/Gemini_Generated_Image_e31a80c357ffc3f7.png', 'Rani Dishwash 5L x 2 - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797675891/Gemini_Generated_Image_f64a84f71a0c9e0d.png', 'Rani Dishwash 5L x 2 - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, '5 Litre Dishwash Liquid', 'primary', 0),
    (v_product_id, 'Dish Wash Liquid 5L', 'primary', 1),
    (v_product_id, '5L Dishwashing Liquid', 'primary', 2),
    (v_product_id, 'Commercial Dishwash Liquid', 'primary', 3),
    (v_product_id, 'Hotel Dishwash Liquid', 'primary', 4),
    (v_product_id, 'Restaurant Dishwashing Liquid', 'primary', 5),
    (v_product_id, 'Bulk Dishwash Liquid', 'primary', 6),
    (v_product_id, 'Dishwash Liquid Wholesale', 'primary', 7),
    (v_product_id, 'Dishwashing Liquid 5 Litre Can', 'primary', 8),
    (v_product_id, 'Dr Rani Dishwash Liquid 5L', 'primary', 9);

  -- book11-item-023 (#22): Dettol Antiseptic Liquid 5 Litre
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-023' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dettol Antiseptic Liquid 5 Litre', 'Hotel Guest Amenities', 'book11-item-023', 22)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dettol Antiseptic Liquid 5 Litre', category = 'Hotel Guest Amenities', display_order = 22, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Dettol Antiseptic Liquid 5 Litre', 'primary', 0);

  -- book11-item-024 (#23): Teepol B-300 Liquid Cleaner 10L
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-024' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Teepol B-300 Liquid Cleaner 10L', 'Hotel Guest Amenities', 'book11-item-024', 23)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Teepol B-300 Liquid Cleaner 10L', category = 'Hotel Guest Amenities', display_order = 23, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797676190/Screenshot_2026-12-19_155812.png', 'Teepol B-300 Liquid Cleaner 10L', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797676189/Screenshot_2026-12-19_155848.png', 'Teepol B-300 Liquid Cleaner 10L - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Teepol B 300 Reckitt Benckiser In India', 'primary', 0),
    (v_product_id, 'Teepol B 300 Reckitt Benckiser In India', 'primary', 1),
    (v_product_id, 'Liquid Multi Surface Cleaner TEEPOL B-300', 'primary', 2),
    (v_product_id, 'Hotel Multipurpose Cleaner', 'new', 3),
    (v_product_id, 'Hotel Multi Surface Cleaner', 'new', 4),
    (v_product_id, 'Commercial Multi Surface Cleaner', 'new', 5),
    (v_product_id, 'Hotel Housekeeping Chemicals', 'new', 6),
    (v_product_id, 'Industrial Liquid Cleaner', 'new', 7),
    (v_product_id, 'Heavy Duty Liquid Cleaner', 'new', 8),
    (v_product_id, 'Kitchen Degreasing Liquid', 'new', 9),
    (v_product_id, 'Commercial Kitchen Cleaner', 'new', 10),
    (v_product_id, 'Neutral pH Liquid Cleaner', 'new', 11),
    (v_product_id, 'Multipurpose Cleaner 10 Litre', 'new', 12);

  -- book11-item-025 (#24): Rani Floor Cleaner 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-025' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Floor Cleaner 5L x 2', 'Hotel Guest Amenities', 'book11-item-025', 24)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Floor Cleaner 5L x 2', category = 'Hotel Guest Amenities', display_order = 24, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797676754/Gemini_Generated_Image_85bd6b033b85d476.png', 'Rani Floor Cleaner 5L x 2', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797676751/Gemini_Generated_Image_bbf6542afb4707ef.png', 'Rani Floor Cleaner 5L x 2 - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797676748/Gemini_Generated_Image_c2b1f6d0df67f4e9.png', 'Rani Floor Cleaner 5L x 2 - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Black Phenyl Floor Cleaner', 'primary', 0),
    (v_product_id, '5 L', 'primary', 1),
    (v_product_id, 'Hotel Floor Cleaner', 'new', 2),
    (v_product_id, 'Floor Cleaner Liquid', 'new', 3),
    (v_product_id, 'Floor Cleaner 5 Litre', 'new', 4),
    (v_product_id, 'Commercial Floor Cleaner', 'new', 5),
    (v_product_id, 'Floor Cleaning Chemical', 'new', 6),
    (v_product_id, 'Hotel Floor Cleaning Liquid', 'new', 7),
    (v_product_id, 'Perfumed Floor Cleaner', 'new', 8),
    (v_product_id, 'Floor Cleaner for Hotels and Resorts', 'new', 9),
    (v_product_id, 'Housekeeping Floor Cleaner', 'new', 10),
    (v_product_id, 'Bulk Floor Cleaner Supplier India', 'new', 11);

  -- book11-item-026 (#25): Rani White Phenyle 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-026' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani White Phenyle 5L x 2', 'Hotel Guest Amenities', 'book11-item-026', 25)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani White Phenyle 5L x 2', category = 'Hotel Guest Amenities', display_order = 25, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797677138/Gemini_Generated_Image_2cc16353e986666e.png', 'Rani White Phenyle 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'White Phenyl Compound', 'primary', 0),
    (v_product_id, 'White Perfumed Phenyl', 'primary', 1),
    (v_product_id, 'Hotel Floor Disinfectant', 'primary', 2),
    (v_product_id, 'Pine Oil Floor Cleaner', 'primary', 3),
    (v_product_id, 'Commercial Floor Cleaning Liquid', 'primary', 4),
    (v_product_id, 'White Floor Cleaning Liquid', 'primary', 5),
    (v_product_id, 'Institutional Floor Cleaner', 'primary', 6),
    (v_product_id, 'Hotel Housekeeping Phenyl', 'primary', 7),
    (v_product_id, 'Liquid Floor Disinfectant', 'primary', 8),
    (v_product_id, 'Pine Phenyl Liquid', 'primary', 9),
    (v_product_id, 'Hotel Cleaning Chemical', 'primary', 10),
    (v_product_id, 'Bulk Floor Cleaner', 'primary', 11),
    (v_product_id, 'Concentrated Floor Cleaner', 'primary', 12),
    (v_product_id, 'White Phenyl 5 Litre', 'primary', 13),
    (v_product_id, 'Professional Floor Cleaner', 'primary', 14),
    (v_product_id, 'Hospital Floor Cleaning Liquid', 'primary', 15),
    (v_product_id, 'Toilet and Floor Cleaning Liquid', 'primary', 16);

  -- book11-item-027 (#26): Rani Black Phenyle 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-027' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Black Phenyle 5L x 2', 'Hotel Guest Amenities', 'book11-item-027', 26)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Black Phenyle 5L x 2', category = 'Hotel Guest Amenities', display_order = 26, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797677411/Gemini_Generated_Image_6d95468cfac3b366.png', 'Rani Black Phenyle 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Black Phenyl 5 Litre', 'primary', 0),
    (v_product_id, 'Black Phenyl for Hotels', 'primary', 1),
    (v_product_id, 'Hotel Black Phenyl', 'primary', 2),
    (v_product_id, 'Black Phenyl Floor Cleaner', 'primary', 3),
    (v_product_id, 'Black Phenyl Liquid', 'primary', 4),
    (v_product_id, '5L Black Phenyl', 'primary', 5),
    (v_product_id, 'Commercial Black Phenyl', 'primary', 6),
    (v_product_id, 'Black Phenyl Disinfectant', 'primary', 7),
    (v_product_id, 'Hotel Floor Disinfectant', 'primary', 8),
    (v_product_id, 'Black Phenyl for Hospitals', 'primary', 9),
    (v_product_id, 'Black Phenyl Wholesale', 'primary', 10),
    (v_product_id, 'Black Phenyl Supplier India', 'primary', 11),
    (v_product_id, 'Diluted Black Phenyl 5L', 'primary', 12),
    (v_product_id, 'Institutional Floor Cleaner', 'primary', 13),
    (v_product_id, 'Black Phenyl for Commercial Cleaning', 'primary', 14);

  -- book11-item-028 (#27): Rani Room Freshner 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-028' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Room Freshner 5L x 2', 'Hotel Guest Amenities', 'book11-item-028', 27)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Room Freshner 5L x 2', category = 'Hotel Guest Amenities', display_order = 27, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797677703/Gemini_Generated_Image_fb0257b7c76331f6.png', 'Rani Room Freshner 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Air Fresheners Room', 'primary', 0),
    (v_product_id, 'Room Freshener 5 Litre', 'primary', 1),
    (v_product_id, 'Hotel Room Freshener', 'primary', 2),
    (v_product_id, 'Liquid Room Freshener', 'primary', 3),
    (v_product_id, 'Air Freshener 5L', 'primary', 4),
    (v_product_id, 'Hotel Air Freshener', 'primary', 5),
    (v_product_id, 'Jasmine Room Freshener', 'primary', 6),
    (v_product_id, 'Commercial Room Freshener', 'primary', 7),
    (v_product_id, 'Room Freshener Liquid 5L', 'primary', 8),
    (v_product_id, 'Hotel Air Freshener Liquid', 'primary', 9),
    (v_product_id, 'Office Room Freshener', 'primary', 10),
    (v_product_id, 'Room Deodorizer Liquid', 'primary', 11),
    (v_product_id, 'Hotel Guest Room Freshener', 'primary', 12),
    (v_product_id, 'Bulk Room Freshener', 'primary', 13),
    (v_product_id, 'Room Freshener Wholesale', 'primary', 14),
    (v_product_id, '5L Jasmine Air Freshener', 'primary', 15);

  -- book11-item-029 (#28): Rani Toilet Cleaner 5L x 2
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-029' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Toilet Cleaner 5L x 2', 'Hotel Guest Amenities', 'book11-item-029', 28)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Toilet Cleaner 5L x 2', category = 'Hotel Guest Amenities', display_order = 28, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797677855/Gemini_Generated_Image_5b211083b0efb10f.png', 'Rani Toilet Cleaner 5L x 2', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Toilet Cleaner 5 Litre', 'primary', 0),
    (v_product_id, 'Hotel Toilet Cleaner', 'primary', 1),
    (v_product_id, 'Toilet Cleaning Liquid 5L', 'primary', 2),
    (v_product_id, 'Commercial Toilet Cleaner', 'primary', 3),
    (v_product_id, 'Toilet Bowl Cleaner', 'primary', 4),
    (v_product_id, 'Toilet Cleaner for Hotels', 'primary', 5),
    (v_product_id, 'Disinfectant Toilet Cleaner', 'primary', 6),
    (v_product_id, 'Liquid Toilet Cleaner 5 Litre', 'primary', 7),
    (v_product_id, 'Bathroom Toilet Cleaner', 'primary', 8),
    (v_product_id, 'Professional Toilet Cleaner', 'primary', 9),
    (v_product_id, 'Heavy Duty Toilet Cleaner', 'primary', 10),
    (v_product_id, 'Hotel Washroom Cleaner', 'primary', 11),
    (v_product_id, 'Toilet Cleaner Wholesale', 'primary', 12),
    (v_product_id, '5L Toilet Cleaner Supplier India', 'primary', 13),
    (v_product_id, 'Blue Toilet Cleaner Liquid', 'primary', 14);

  -- book11-item-030 (#29): Tooth Brush
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-030' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Tooth Brush', 'Hotel Guest Amenities', 'book11-item-030', 29)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Tooth Brush', category = 'Hotel Guest Amenities', display_order = 29, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672208/Gemini_Generated_Image_b8eef06d40fbf908.png', 'Tooth Brush', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672247/Gemini_Generated_Image_3e9a315528b9f3cb_1.png', 'Tooth Brush - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Adults Tooth Brush Transparent', 'primary', 0),
    (v_product_id, 'Medium White Hotel Disposable Toothbrush / White Toothbrush Hotel Amenities / Manual Toothbrush For Hotel / Hotel Soft Hotel Tooth Brush / Medium White Toothbrush', 'primary', 1),
    (v_product_id, 'Hotel Disposable Toothbrush', 'new', 2),
    (v_product_id, 'Hotel Toothbrush', 'new', 3),
    (v_product_id, 'Toothbrush for Hotels', 'new', 4),
    (v_product_id, 'Hotel Guest Toothbrush', 'new', 5),
    (v_product_id, 'Disposable Toothbrush for Hotels', 'new', 6),
    (v_product_id, 'Hotel Amenities Toothbrush', 'new', 7),
    (v_product_id, 'Hotel Room Toothbrush', 'new', 8),
    (v_product_id, 'Hotel Toothbrush Wholesale', 'new', 9),
    (v_product_id, 'Hotel Toothbrush Supplier India', 'new', 10),
    (v_product_id, 'Bulk Disposable Toothbrush', 'new', 11);

  -- book11-item-031 (#30): Paste - Anchor
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-031' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Paste - Anchor', 'Hotel Guest Amenities', 'book11-item-031', 30)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Paste - Anchor', category = 'Hotel Guest Amenities', display_order = 30, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672515/Gemini_Generated_Image_80db0b67b77118e5.png', 'Paste - Anchor', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672513/Gemini_Generated_Image_87d6896d1ff6ec43.png', 'Paste - Anchor - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672612/Gemini_Generated_Image_8d78a63cc693732c.png', 'Paste - Anchor - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Anchor Cool Mint Toothpaste, Packaging Size: 8 gm', 'primary', 0),
    (v_product_id, 'Hotel Toothpaste 8g', 'new', 1),
    (v_product_id, 'Anchor Toothpaste 8gm', 'new', 2),
    (v_product_id, '8g Hotel Toothpaste', 'new', 3),
    (v_product_id, 'Hotel Guest Toothpaste', 'new', 4),
    (v_product_id, 'Mini Toothpaste for Hotels', 'new', 5),
    (v_product_id, 'Travel Size Toothpaste 8g', 'new', 6),
    (v_product_id, 'Hotel Dental Toothpaste', 'new', 7),
    (v_product_id, 'Anchor White Toothpaste 8g', 'new', 8),
    (v_product_id, 'Hotel Toothpaste Tube', 'new', 9),
    (v_product_id, 'Hotel Toothpaste Wholesale', 'new', 10);

  -- book11-item-032 (#31): Paste - Sudanata
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-032' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Paste - Sudanata', 'Hotel Guest Amenities', 'book11-item-032', 31)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Paste - Sudanata', category = 'Hotel Guest Amenities', display_order = 31, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672828/Gemini_Generated_Image_d69dc235605b8699.png', 'Paste - Sudanata', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672827/Gemini_Generated_Image_122c04dd0dc7543d.png', 'Paste - Sudanata - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797672929/Gemini_Generated_Image_ce2c66ee0c71ab34.png', 'Paste - Sudanata - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Herbal Ayurvedic Sri Sri Sudanta Toothpaste', 'primary', 0),
    (v_product_id, 'Herbal 7 gram Tooth paste, Tube', 'primary', 1);

  -- book11-item-033 (#32): Paste - Dabur
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-033' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Paste - Dabur', 'Hotel Guest Amenities', 'book11-item-033', 32)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Paste - Dabur', category = 'Hotel Guest Amenities', display_order = 32, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-034 (#33): Paste - Colgate
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-034' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Paste - Colgate', 'Hotel Guest Amenities', 'book11-item-034', 33)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Paste - Colgate', category = 'Hotel Guest Amenities', display_order = 33, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797673289/Gemini_Generated_Image_1977cc84eb3de68e_1.png', 'Paste - Colgate', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797673288/Gemini_Generated_Image_37b87694788b1785.png', 'Paste - Colgate - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Colgate Toothpaste', 'primary', 0),
    (v_product_id, 'Colgate Toothpaste for Hotels', 'primary', 1),
    (v_product_id, 'Hotel Colgate Toothpaste', 'primary', 2),
    (v_product_id, 'Colgate Toothpaste 8g', 'primary', 3),
    (v_product_id, 'Colgate Hotel Toothpaste 8gm', 'primary', 4),
    (v_product_id, 'Hotel Guest Colgate Toothpaste', 'primary', 5),
    (v_product_id, 'Mini Colgate Toothpaste', 'primary', 6),
    (v_product_id, 'Colgate Travel Size Toothpaste', 'primary', 7),
    (v_product_id, 'Colgate Dental Kit Toothpaste', 'primary', 8),
    (v_product_id, 'Colgate Toothpaste Wholesale', 'primary', 9),
    (v_product_id, 'Colgate Toothpaste Supplier India', 'primary', 10);

  -- book11-item-035 (#34): Paste - Colgate (another entry)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-035' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Paste - Colgate (another entry)', 'Hotel Guest Amenities', 'book11-item-035', 34)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Paste - Colgate (another entry)', category = 'Hotel Guest Amenities', display_order = 34, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-036 (#35): Shaving Razor
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-036' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shaving Razor', 'Hotel Guest Amenities', 'book11-item-036', 35)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shaving Razor', category = 'Hotel Guest Amenities', display_order = 35, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797678328/Gemini_Generated_Image_71192a274c3b2260.png', 'Shaving Razor', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797678420/Gemini_Generated_Image_bd32a26b34239c79.png', 'Shaving Razor - Image 2', false, 1),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797678315/Gemini_Generated_Image_a61c1f70c743f29e.png', 'Shaving Razor - Image 3', false, 2);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Dorco Disposable Razor', 'primary', 0),
    (v_product_id, 'Plastic Dorco Blue Shaving Razor', 'primary', 1),
    (v_product_id, 'Plastic Dorco Disposable Razor for Hotels', 'primary', 2),
    (v_product_id, 'Dorco Disposable Razor -TNC100', 'primary', 3),
    (v_product_id, 'Hotel Disposable Shaving Razor', 'primary', 4),
    (v_product_id, '2 Blade Disposable Razor', 'primary', 5),
    (v_product_id, 'Hotel Guest Shaving Razor', 'primary', 6),
    (v_product_id, 'Blue Disposable Shaving Razor', 'primary', 7),
    (v_product_id, 'Twin Blade Shaving Razor', 'primary', 8),
    (v_product_id, 'Hotel Amenity Razor', 'primary', 9),
    (v_product_id, 'Single Use Shaving Razor', 'primary', 10),
    (v_product_id, 'Plastic Handle Shaving Razor', 'primary', 11),
    (v_product_id, 'Disposable Safety Razor', 'primary', 12),
    (v_product_id, 'Hotel Guest Razor', 'primary', 13),
    (v_product_id, 'Professional Disposable Razor', 'primary', 14),
    (v_product_id, 'Hotel Grooming Razor', 'primary', 15),
    (v_product_id, 'Disposable Razor for Resorts', 'primary', 16),
    (v_product_id, 'Bulk Disposable Shaving Razor', 'primary', 17),
    (v_product_id, 'Disposable Razor Wholesale India', 'primary', 18);

  -- book11-item-037 (#36): 35. Shaving Gel
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-037' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('35. Shaving Gel', 'Hotel Guest Amenities', 'book11-item-037', 36)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = '35. Shaving Gel', category = 'Hotel Guest Amenities', display_order = 36, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797678682/Gemini_Generated_Image_d2911f852469af8b.png', '35. Shaving Gel', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Shaving Gel for Hotel', 'primary', 0),
    (v_product_id, 'Hotel Shaving Gel', 'primary', 1),
    (v_product_id, 'Hotel Guest Shaving Gel', 'primary', 2),
    (v_product_id, 'Shaving Gel Sachet', 'primary', 3),
    (v_product_id, '4g Shaving Gel Sachet', 'primary', 4),
    (v_product_id, 'Disposable Shaving Gel', 'primary', 5),
    (v_product_id, 'Hotel Amenities Shaving Gel', 'primary', 6),
    (v_product_id, 'Single Use Shaving Gel', 'primary', 7),
    (v_product_id, 'Shaving Gel for Hotels & Resorts', 'primary', 8),
    (v_product_id, 'Hotel Razor Shaving Gel', 'primary', 9),
    (v_product_id, 'Mini Shaving Gel Sachet', 'primary', 10),
    (v_product_id, 'Shaving Gel Pouch', 'primary', 11),
    (v_product_id, 'Travel Size Shaving Gel', 'primary', 12),
    (v_product_id, 'Shaving Gel Wholesale India', 'primary', 13),
    (v_product_id, 'Shaving Gel Supplier India', 'primary', 14);

  -- book11-item-038 (#37): Comb
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-038' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Comb', 'Hotel Guest Amenities', 'book11-item-038', 37)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Comb', category = 'Hotel Guest Amenities', display_order = 37, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656025/Gemini_Generated_Image_fe57304afe8ba2d8.png', 'Comb', true, 0),
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797656025/Gemini_Generated_Image_5c462072d78b0ce8.png', 'Comb - Image 2', false, 1);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Guest Comb', 'primary', 0),
    (v_product_id, 'Hotel Hair Comb', 'primary', 1),
    (v_product_id, 'Hotel Comb', 'primary', 2),
    (v_product_id, 'Plastic Hotel Comb', 'primary', 3),
    (v_product_id, 'Comb for Hotel Guests', 'primary', 4),
    (v_product_id, 'Hotel Comb in Butter Paper', 'primary', 5),
    (v_product_id, 'Hotel Disposable Comb', 'primary', 6),
    (v_product_id, 'Hotel Comb Paper Wrapper', 'primary', 7),
    (v_product_id, 'Individually Packed Hotel Comb', 'primary', 8),
    (v_product_id, 'Hotel Guest Room Comb', 'primary', 9),
    (v_product_id, 'Hotel Amenities Comb', 'primary', 10),
    (v_product_id, 'Plastic Hair Comb for Hotels', 'primary', 11),
    (v_product_id, 'Hotel Toiletries Comb', 'primary', 12),
    (v_product_id, 'White Hotel Guest Comb', 'primary', 13),
    (v_product_id, 'Hotel Grooming Comb', 'primary', 14),
    (v_product_id, 'Guest Room Hair Comb', 'primary', 15),
    (v_product_id, 'Hotel Comb with Paper Packaging', 'primary', 16),
    (v_product_id, 'Travel Size Hotel Comb', 'primary', 17),
    (v_product_id, 'Hotel Comb Wholesale', 'primary', 18),
    (v_product_id, 'Hotel Comb Supplier India', 'primary', 19);

  -- book11-item-039 (#38): Shoe Shiner
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-039' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shoe Shiner', 'Hotel Guest Amenities', 'book11-item-039', 38)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shoe Shiner', category = 'Hotel Guest Amenities', display_order = 38, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797680388/Gemini_Generated_Image_013f77dea66a1566.png', 'Shoe Shiner', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Shoe Shiner', 'primary', 0),
    (v_product_id, 'Shoe Shine Sponge', 'primary', 1),
    (v_product_id, 'Hotel Shoe Shine Sponge', 'primary', 2),
    (v_product_id, 'Shoe Polish Sponge', 'primary', 3),
    (v_product_id, 'Disposable Shoe Shiner', 'primary', 4),
    (v_product_id, 'Hotel Shoe Polish', 'primary', 5),
    (v_product_id, 'Instant Shoe Shine Sponge', 'primary', 6),
    (v_product_id, 'Shoe Shiner for Hotels', 'primary', 7),
    (v_product_id, 'Hotel Guest Shoe Shiner', 'primary', 8),
    (v_product_id, 'Disposable Shoe Shine Sponge', 'primary', 9),
    (v_product_id, 'Shoe Shine Box', 'primary', 10),
    (v_product_id, 'Hotel Shoe Care Kit', 'primary', 11),
    (v_product_id, 'Shoe Cleaning Sponge', 'primary', 12),
    (v_product_id, 'Shoe Shiner Wholesale', 'primary', 13),
    (v_product_id, 'Hotel Shoe Shiner Supplier India', 'primary', 14);

  -- book11-item-040 (#39): Butter Paper
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-040' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Butter Paper', 'Hotel Guest Amenities', 'book11-item-040', 39)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Butter Paper', category = 'Hotel Guest Amenities', display_order = 39, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-041 (#40): WC Band
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-041' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('WC Band', 'Hotel Guest Amenities', 'book11-item-041', 40)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'WC Band', category = 'Hotel Guest Amenities', display_order = 40, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797679409/Gemini_Generated_Image_9aa602844471123c.png', 'WC Band', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel WC Band', 'primary', 0),
    (v_product_id, 'Toilet Seat Band', 'primary', 1),
    (v_product_id, 'Hotel Toilet Seat Band', 'primary', 2),
    (v_product_id, 'Disposable WC Band', 'primary', 3),
    (v_product_id, 'Paper WC Band', 'primary', 4),
    (v_product_id, 'WC Toilet Seat Band', 'primary', 5),
    (v_product_id, 'Sanitized Toilet Seat Band', 'primary', 6),
    (v_product_id, 'Hotel WC Seat Band', 'primary', 7),
    (v_product_id, 'Toilet Seat Hygiene Band', 'primary', 8),
    (v_product_id, 'Toilet Seat Sanitization Band', 'primary', 9),
    (v_product_id, 'Hotel Bathroom Hygiene Band', 'primary', 10),
    (v_product_id, 'Toilet Seat Paper Band', 'primary', 11),
    (v_product_id, 'Disposable Toilet Seat Band', 'primary', 12),
    (v_product_id, 'Hotel Guest WC Band', 'primary', 13),
    (v_product_id, 'Printed WC Band for Hotels', 'primary', 14);

  -- book11-item-042 (#41): Sewing Kit
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-042' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Sewing Kit', 'Hotel Guest Amenities', 'book11-item-042', 41)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Sewing Kit', category = 'Hotel Guest Amenities', display_order = 41, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Sewing Kit', 'primary', 0),
    (v_product_id, 'Sweing Kit', 'primary', 1);

  -- book11-item-043 (#42): Shower Cap
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-043' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shower Cap', 'Hotel Guest Amenities', 'book11-item-043', 42)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shower Cap', category = 'Hotel Guest Amenities', display_order = 42, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-045 (#43): Glass Coster
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-045' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Glass Coster', 'Hotel Guest Amenities', 'book11-item-045', 43)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Glass Coster', category = 'Hotel Guest Amenities', display_order = 43, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797679641/Gemini_Generated_Image_8500a3caa6f59927.png', 'Glass Coster', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Diversey Taski R3 - 5 Ltr', 'primary', 0),
    (v_product_id, 'Glass Coster', 'primary', 1),
    (v_product_id, 'Hotel Glass Coaster', 'primary', 2),
    (v_product_id, 'Hotel Paper Coaster', 'primary', 3),
    (v_product_id, 'Glass Coaster for Hotels', 'primary', 4),
    (v_product_id, 'Hotel Table Coaster', 'primary', 5),
    (v_product_id, 'Disposable Hotel Coaster', 'primary', 6),
    (v_product_id, 'Paper Coaster for Glass', 'primary', 7),
    (v_product_id, 'Hotel Guest Room Coaster', 'primary', 8),
    (v_product_id, 'Hotel Cup Coaster', 'primary', 9),
    (v_product_id, 'Round Paper Coaster', 'primary', 10),
    (v_product_id, 'Printed Hotel Coaster', 'primary', 11),
    (v_product_id, 'Hotel Coaster with Logo', 'primary', 12),
    (v_product_id, 'Absorbent Paper Coaster', 'primary', 13),
    (v_product_id, 'Restaurant Table Coaster', 'primary', 14),
    (v_product_id, 'Hotel Bar Coaster', 'primary', 15),
    (v_product_id, 'Hotel Coaster Wholesale India', 'primary', 16);

  -- book11-item-046 (#44): Glass Cover
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-046' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Glass Cover', 'Hotel Guest Amenities', 'book11-item-046', 44)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Glass Cover', category = 'Hotel Guest Amenities', display_order = 44, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797679966/Gemini_Generated_Image_184f9b6d405805ed.png', 'Glass Cover', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Glass Cover', 'primary', 0),
    (v_product_id, 'Hotel Glass Cover', 'primary', 1),
    (v_product_id, 'Paper Glass Cover', 'primary', 2),
    (v_product_id, 'Hotel Paper Glass Cover', 'primary', 3),
    (v_product_id, 'Drinking Glass Cover', 'primary', 4),
    (v_product_id, 'Glass Cover for Hotels', 'primary', 5),
    (v_product_id, 'Disposable Glass Cover', 'primary', 6),
    (v_product_id, 'Hotel Drinking Glass Cover', 'primary', 7),
    (v_product_id, 'Printed Hotel Glass Cover', 'primary', 8),
    (v_product_id, 'Glass Hygiene Cover', 'primary', 9),
    (v_product_id, 'Hotel Glass Dust Cover', 'primary', 10),
    (v_product_id, 'Paper Cover for Drinking Glass', 'primary', 11),
    (v_product_id, 'Sanitized Glass Cover', 'primary', 12),
    (v_product_id, 'Hotel Room Glass Cover', 'primary', 13),
    (v_product_id, 'Glass Cover Paper', 'primary', 14),
    (v_product_id, 'Hotel Glass Cover Wholesale', 'primary', 15);

  -- book11-item-047 (#45): Dispenser 1 SS
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-047' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dispenser 1 SS', 'Hotel Guest Amenities', 'book11-item-047', 45)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dispenser 1 SS', category = 'Hotel Guest Amenities', display_order = 45, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Plastic Manual Soap Dispensers', 'primary', 0),
    (v_product_id, 'Manual ABS Liquid Soap Dispenser', 'primary', 1),
    (v_product_id, 'Stainless Steel Manual Hand Wash Dispenser', 'primary', 2),
    (v_product_id, 'Stainless Steel Soap Dispenser', 'primary', 3),
    (v_product_id, 'Hotel Soap Dispenser', 'primary', 4),
    (v_product_id, 'SS Wall Mounted Dispenser', 'primary', 5),
    (v_product_id, 'Single Soap Dispenser Holder', 'primary', 6),
    (v_product_id, 'Stainless Steel Dispenser Holder', 'primary', 7),
    (v_product_id, 'Hotel Bathroom Dispenser', 'primary', 8),
    (v_product_id, 'Wall Mounted Liquid Soap Dispenser', 'primary', 9),
    (v_product_id, 'SS Soap Dispenser Bracket', 'primary', 10),
    (v_product_id, 'Hotel Shampoo Dispenser Holder', 'primary', 11),
    (v_product_id, 'Single Inox Dispenser Holder', 'primary', 12),
    (v_product_id, 'Bathroom Liquid Dispenser', 'primary', 13),
    (v_product_id, 'Hotel Hand Wash Dispenser', 'primary', 14),
    (v_product_id, 'SS304 Soap Dispenser', 'primary', 15),
    (v_product_id, 'Commercial Soap Dispenser', 'primary', 16),
    (v_product_id, 'Hotel Amenities Dispenser', 'primary', 17);

  -- book11-item-048 (#46): Dispenser 2 SS
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-048' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dispenser 2 SS', 'Hotel Guest Amenities', 'book11-item-048', 46)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dispenser 2 SS', category = 'Hotel Guest Amenities', display_order = 46, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Double Soap Dispenser', 'primary', 0),
    (v_product_id, 'Double Liquid Soap Dispenser', 'primary', 1),
    (v_product_id, 'Hotel Double Soap Dispenser', 'primary', 2),
    (v_product_id, 'Stainless Steel Double Dispenser', 'primary', 3),
    (v_product_id, 'Dual Liquid Soap Dispenser', 'primary', 4),
    (v_product_id, 'Wall Mounted Double Dispenser', 'primary', 5),
    (v_product_id, 'Hotel Shampoo Dispenser', 'primary', 6),
    (v_product_id, 'Double Shampoo Dispenser', 'primary', 7),
    (v_product_id, 'Hotel Bathroom Dispenser', 'primary', 8),
    (v_product_id, '2 Chamber Soap Dispenser', 'primary', 9),
    (v_product_id, 'Stainless Steel Shampoo Dispenser', 'primary', 10),
    (v_product_id, 'Hotel Hand Wash Dispenser', 'primary', 11),
    (v_product_id, 'Commercial Soap Dispenser', 'primary', 12),
    (v_product_id, 'Dual Chamber Bathroom Dispenser', 'primary', 13),
    (v_product_id, 'Double Dispenser Wholesale India', 'primary', 14);

  -- book11-item-049 (#47): Dispenser 3 SS
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-049' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Dispenser 3 SS', 'Hotel Guest Amenities', 'book11-item-049', 47)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Dispenser 3 SS', category = 'Hotel Guest Amenities', display_order = 47, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Manual Triple Dispenser (Shampoo, Shower Gel & Conditioner)', 'primary', 0),
    (v_product_id, 'Triple Soap Dispenser', 'primary', 1),
    (v_product_id, 'Hotel Triple Soap Dispenser', 'primary', 2),
    (v_product_id, 'Triple Liquid Soap Dispenser', 'primary', 3),
    (v_product_id, '3 Chamber Soap Dispenser', 'primary', 4),
    (v_product_id, 'Stainless Steel Triple Dispenser', 'primary', 5),
    (v_product_id, 'Hotel Shampoo Dispenser', 'primary', 6),
    (v_product_id, 'Triple Shampoo Dispenser', 'primary', 7),
    (v_product_id, 'Wall Mounted Triple Dispenser', 'primary', 8),
    (v_product_id, 'Hotel Bathroom Dispenser', 'primary', 9),
    (v_product_id, 'Three Chamber Liquid Dispenser', 'primary', 10),
    (v_product_id, 'Hotel Shampoo Conditioner Dispenser', 'primary', 11),
    (v_product_id, 'Commercial Triple Soap Dispenser', 'primary', 12),
    (v_product_id, 'SS3 Liquid Soap Dispenser', 'primary', 13),
    (v_product_id, 'Triple Dispenser for Hotels', 'primary', 14),
    (v_product_id, 'Triple Soap Dispenser Wholesale India', 'primary', 15);

  -- book11-item-050 (#48): Shoe Shiner Strip
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-050' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shoe Shiner Strip', 'Hotel Guest Amenities', 'book11-item-050', 48)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shoe Shiner Strip', category = 'Hotel Guest Amenities', display_order = 48, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-051 (#49): Laundry Bag 17 × 20
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-051' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Laundry Bag 17 × 20', 'Hotel Guest Amenities', 'book11-item-051', 49)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Laundry Bag 17 × 20', category = 'Hotel Guest Amenities', display_order = 49, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797681280/Gemini_Generated_Image_8cc1e9fc29a777d4.png', 'Laundry Bag 17 × 20', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Laundry Bag', 'primary', 0),
    (v_product_id, 'Laundry Bag for Hotels', 'primary', 1),
    (v_product_id, 'Hotel Guest Laundry Bag', 'primary', 2),
    (v_product_id, 'Hotel Laundry Bag 17x20', 'primary', 3),
    (v_product_id, 'Hotel Room Laundry Bag', 'primary', 4),
    (v_product_id, 'Guest Room Laundry Bag', 'primary', 5),
    (v_product_id, 'Disposable Hotel Laundry Bag', 'primary', 6),
    (v_product_id, 'Non Woven Laundry Bag', 'primary', 7),
    (v_product_id, 'White Hotel Laundry Bag', 'primary', 8),
    (v_product_id, 'Hotel Guest Clothes Bag', 'primary', 9),
    (v_product_id, 'Hotel Laundry Collection Bag', 'primary', 10),
    (v_product_id, 'Hotel Clothes Laundry Bag', 'primary', 11),
    (v_product_id, 'Hotel Amenities Laundry Bag', 'primary', 12),
    (v_product_id, 'Laundry Bag for Resorts', 'primary', 13),
    (v_product_id, 'Hotel Laundry Bag Wholesale', 'primary', 14);

  -- book11-item-052 (#50): Laundry Bag 17 × 20 (second variant)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-052' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Laundry Bag 17 × 20 (second variant)', 'Hotel Guest Amenities', 'book11-item-052', 50)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Laundry Bag 17 × 20 (second variant)', category = 'Hotel Guest Amenities', display_order = 50, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-053 (#51): Laundry Bag 17 × 20 (third variant)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-053' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Laundry Bag 17 × 20 (third variant)', 'Hotel Guest Amenities', 'book11-item-053', 51)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Laundry Bag 17 × 20 (third variant)', category = 'Hotel Guest Amenities', display_order = 51, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-054 (#52): Hotel Soap W 10 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-054' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 10 g', 'Hotel Guest Amenities', 'book11-item-054', 52)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 10 g', category = 'Hotel Guest Amenities', display_order = 52, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-055 (#53): Hotel Soap W 12 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-055' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 12 g', 'Hotel Guest Amenities', 'book11-item-055', 53)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 12 g', category = 'Hotel Guest Amenities', display_order = 53, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-056 (#54): Hotel Soap W 15 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-056' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 15 g', 'Hotel Guest Amenities', 'book11-item-056', 54)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 15 g', category = 'Hotel Guest Amenities', display_order = 54, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'White Hotel Amenities Soap', 'primary', 0),
    (v_product_id, '15gm Hotel Guest Soaps', 'primary', 1);

  -- book11-item-057 (#55): Hotel Soap W 20 g
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-057' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Hotel Soap W 20 g', 'Hotel Guest Amenities', 'book11-item-057', 55)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Hotel Soap W 20 g', category = 'Hotel Guest Amenities', display_order = 55, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Hotel Soap 20gm', 'primary', 0);

  -- book11-item-058 (#56): Shampoo 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-058' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Shampoo 50 Ltr', 'Hotel Guest Amenities', 'book11-item-058', 56)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Shampoo 50 Ltr', category = 'Hotel Guest Amenities', display_order = 56, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-059 (#57): 57. Shower Gel 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-059' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('57. Shower Gel 50 Ltr', 'Hotel Guest Amenities', 'book11-item-059', 57)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = '57. Shower Gel 50 Ltr', category = 'Hotel Guest Amenities', display_order = 57, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-060 (#58): Body Lotion 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-060' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Body Lotion 50 Ltr', 'Hotel Guest Amenities', 'book11-item-060', 58)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Body Lotion 50 Ltr', category = 'Hotel Guest Amenities', display_order = 58, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-062 (#59): Rani Glass Cleaner 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-062' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Glass Cleaner 50 Ltr', 'Hotel Guest Amenities', 'book11-item-062', 59)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Glass Cleaner 50 Ltr', category = 'Hotel Guest Amenities', display_order = 59, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682188/Gemini_Generated_Image_b767aeb562036d62.png', 'Rani Glass Cleaner 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Glass Cleaner Concentrate', 'primary', 0),
    (v_product_id, 'Glass Cleaner Concentrate 50L', 'primary', 1),
    (v_product_id, 'Concentrated Glass Cleaner', 'primary', 2),
    (v_product_id, 'Hotel Glass Cleaner Concentrate', 'primary', 3),
    (v_product_id, 'Commercial Glass Cleaner', 'primary', 4),
    (v_product_id, 'Glass Cleaning Chemical', 'primary', 5),
    (v_product_id, 'Window Glass Cleaner Concentrate', 'primary', 6),
    (v_product_id, 'Glass Cleaner Liquid 50 Litre', 'primary', 7),
    (v_product_id, 'Bulk Glass Cleaner', 'primary', 8),
    (v_product_id, 'Industrial Glass Cleaner', 'primary', 9),
    (v_product_id, 'Glass Cleaner 1:40 Dilution', 'primary', 10),
    (v_product_id, 'Professional Glass Cleaning Liquid', 'primary', 11),
    (v_product_id, 'Mirror Cleaner Concentrate', 'primary', 12),
    (v_product_id, 'Glass Cleaner Wholesale India', 'primary', 13),
    (v_product_id, 'Hotel Window Cleaning Chemical', 'primary', 14);

  -- book11-item-063 (#60): Rani Dishwash 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-063' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Dishwash 50 Ltr', 'Hotel Guest Amenities', 'book11-item-063', 60)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Dishwash 50 Ltr', category = 'Hotel Guest Amenities', display_order = 60, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682045/Gemini_Generated_Image_1586cf4f7d6a4191_1.png', 'Rani Dishwash 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Dishwash Liquid Concentrate', 'primary', 0),
    (v_product_id, 'Dish Wash Concentrate 50L', 'primary', 1),
    (v_product_id, 'Commercial Dishwash Liquid', 'primary', 2),
    (v_product_id, 'Concentrated Dishwashing Liquid', 'primary', 3),
    (v_product_id, 'Hotel Dishwash Liquid', 'primary', 4),
    (v_product_id, 'Industrial Dishwashing Liquid', 'primary', 5),
    (v_product_id, 'Dishwashing Concentrate 50kg', 'primary', 6),
    (v_product_id, 'Commercial Kitchen Dishwash Liquid', 'primary', 7),
    (v_product_id, 'Bulk Dishwash Liquid', 'primary', 8),
    (v_product_id, 'Hotel Kitchen Cleaning Liquid', 'primary', 9),
    (v_product_id, 'Dishwashing Liquid Wholesale', 'primary', 10),
    (v_product_id, 'Restaurant Dishwash Liquid', 'primary', 11),
    (v_product_id, 'Utensil Cleaning Liquid Concentrate', 'primary', 12),
    (v_product_id, 'Institutional Dishwash Liquid', 'primary', 13),
    (v_product_id, 'Dishwash Concentrate Supplier India', 'primary', 14);

  -- book11-item-064 (#61): Rani Detergent Liquid 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-064' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Detergent Liquid 50 Ltr', 'Hotel Guest Amenities', 'book11-item-064', 61)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Detergent Liquid 50 Ltr', category = 'Hotel Guest Amenities', display_order = 61, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682528/Gemini_Generated_Image_817755afb8b95d30.png', 'Rani Detergent Liquid 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Liquid Detergent Concentrate', 'primary', 0),
    (v_product_id, 'Liquid Laundry Detergent 50L', 'primary', 1),
    (v_product_id, 'Hotel Laundry Detergent', 'primary', 2),
    (v_product_id, 'Laundry Detergent Concentrate 50L', 'primary', 3),
    (v_product_id, 'Commercial Laundry Detergent', 'primary', 4),
    (v_product_id, 'Industrial Liquid Detergent', 'primary', 5),
    (v_product_id, 'Hotel Washing Liquid', 'primary', 6),
    (v_product_id, 'Enzyme Based Liquid Detergent', 'primary', 7),
    (v_product_id, 'Laundry Liquid for Hotels', 'primary', 8),
    (v_product_id, 'Concentrated Laundry Liquid', 'primary', 9),
    (v_product_id, 'Lavender Liquid Detergent', 'primary', 10),
    (v_product_id, 'Bulk Laundry Detergent', 'primary', 11),
    (v_product_id, 'Washing Machine Liquid Detergent', 'primary', 12),
    (v_product_id, 'Professional Laundry Chemicals', 'primary', 13),
    (v_product_id, 'Liquid Detergent Wholesale India', 'primary', 14);

  -- book11-item-065 (#62): Rani Floor Cleaner 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-065' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Floor Cleaner 50 Ltr', 'Hotel Guest Amenities', 'book11-item-065', 62)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Floor Cleaner 50 Ltr', category = 'Hotel Guest Amenities', display_order = 62, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682726/Gemini_Generated_Image_f412582d75ca0246.png', 'Rani Floor Cleaner 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Floor Cleaner Concentrate', 'primary', 0),
    (v_product_id, 'Floor Cleaner Concentrate 50L', 'primary', 1),
    (v_product_id, 'Jasmine Floor Cleaner', 'primary', 2),
    (v_product_id, 'Jasmine Floor Cleaner Concentrate', 'primary', 3),
    (v_product_id, 'Commercial Floor Cleaner', 'primary', 4),
    (v_product_id, 'Hotel Floor Cleaner Concentrate', 'primary', 5),
    (v_product_id, 'Concentrated Floor Cleaning Liquid', 'primary', 6),
    (v_product_id, 'Perfumed Floor Cleaner', 'primary', 7),
    (v_product_id, 'Bulk Floor Cleaner 50 Litre', 'primary', 8),
    (v_product_id, 'Industrial Floor Cleaner Liquid', 'primary', 9),
    (v_product_id, 'Floor Cleaning Chemical', 'primary', 10),
    (v_product_id, 'Professional Floor Cleaner', 'primary', 11),
    (v_product_id, 'Liquid Floor Cleaner Wholesale', 'primary', 12),
    (v_product_id, 'Floor Cleaner Supplier India', 'primary', 13),
    (v_product_id, 'Commercial Floor Cleaning Chemical', 'primary', 14);

  -- book11-item-066 (#63): Rani White Phenyle 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-066' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani White Phenyle 50 Ltr', 'Hotel Guest Amenities', 'book11-item-066', 63)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani White Phenyle 50 Ltr', category = 'Hotel Guest Amenities', display_order = 63, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682037/Gemini_Generated_Image_75b8703e702a58c4.png', 'Rani White Phenyle 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'White Phenyl Concentrate', 'primary', 0),
    (v_product_id, 'White Phenyl Concentrate 50L', 'primary', 1),
    (v_product_id, 'Concentrated White Phenyl', 'primary', 2),
    (v_product_id, 'Commercial White Phenyl', 'primary', 3),
    (v_product_id, 'Hotel White Phenyl', 'primary', 4),
    (v_product_id, 'White Phenyl Floor Cleaner', 'primary', 5),
    (v_product_id, 'White Phenyl Liquid Concentrate', 'primary', 6),
    (v_product_id, 'White Phenyl 50 Litre', 'primary', 7),
    (v_product_id, 'Floor Phenyl Concentrate', 'primary', 8),
    (v_product_id, 'White Phenyl Wholesale', 'primary', 9),
    (v_product_id, 'Industrial White Phenyl', 'primary', 10),
    (v_product_id, 'Professional Floor Cleaning Phenyl', 'primary', 11),
    (v_product_id, 'White Phenyl Supplier India', 'primary', 12),
    (v_product_id, 'Bulk White Phenyl Concentrate', 'primary', 13),
    (v_product_id, 'Hotel Floor Cleaning Chemical', 'primary', 14);

  -- book11-item-067 (#64): Rani Black Phenyle 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-067' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Black Phenyle 50 Ltr', 'Hotel Guest Amenities', 'book11-item-067', 64)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Black Phenyle 50 Ltr', category = 'Hotel Guest Amenities', display_order = 64, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797682033/Gemini_Generated_Image_6828a3158c14262d.png', 'Rani Black Phenyle 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Black Phenyl Concentrate', 'primary', 0),
    (v_product_id, 'Black Phenyl 50L', 'primary', 1),
    (v_product_id, 'Black Phenyl Compound', 'primary', 2),
    (v_product_id, '50L Black Phenyl Concentrate', 'primary', 3),
    (v_product_id, 'Black Phenyl Floor Cleaner', 'primary', 4),
    (v_product_id, 'Concentrated Black Phenyl', 'primary', 5),
    (v_product_id, 'Hotel Black Phenyl', 'primary', 6),
    (v_product_id, 'Commercial Black Phenyl', 'primary', 7),
    (v_product_id, 'Black Phenyl Liquid', 'primary', 8),
    (v_product_id, 'Black Phenyl for Hotels', 'primary', 9),
    (v_product_id, 'Black Phenyl Disinfectant', 'primary', 10),
    (v_product_id, 'Black Phenyl Wholesale', 'primary', 11),
    (v_product_id, 'Industrial Black Phenyl', 'primary', 12),
    (v_product_id, 'Black Phenyl Supplier India', 'primary', 13),
    (v_product_id, 'Black Phenyl Compound Concentrate', 'primary', 14);

  -- book11-item-068 (#65): Rani Room Freshner 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-068' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Room Freshner 50 Ltr', 'Hotel Guest Amenities', 'book11-item-068', 65)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Room Freshner 50 Ltr', category = 'Hotel Guest Amenities', display_order = 65, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-069 (#66): Rani Toilet Cleaner 50 Ltr
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-069' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Rani Toilet Cleaner 50 Ltr', 'Hotel Guest Amenities', 'book11-item-069', 66)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Rani Toilet Cleaner 50 Ltr', category = 'Hotel Guest Amenities', display_order = 66, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_images (product_id, image_url, alt_text, is_primary, sort_order) VALUES
    (v_product_id, 'https://res.cloudinary.com/q2dejatz/image/upload/v1797683175/Gemini_Generated_Image_afb83a95c3537a34.png', 'Rani Toilet Cleaner 50 Ltr', true, 0);
  INSERT INTO public.product_keywords (product_id, keyword, keyword_type, sort_order) VALUES
    (v_product_id, 'Toilet Cleaner Concentrate', 'primary', 0),
    (v_product_id, 'Toilet Cleaner Concentrate 50L', 'primary', 1),
    (v_product_id, 'Commercial Toilet Cleaner', 'primary', 2),
    (v_product_id, 'Hotel Toilet Cleaner', 'primary', 3),
    (v_product_id, 'Concentrated Toilet Cleaner', 'primary', 4),
    (v_product_id, 'Toilet Cleaning Chemical', 'primary', 5),
    (v_product_id, 'Industrial Toilet Cleaner', 'primary', 6),
    (v_product_id, 'Toilet Cleaner Liquid 50 Litre', 'primary', 7),
    (v_product_id, 'Bulk Toilet Cleaner', 'primary', 8),
    (v_product_id, 'Hotel Bathroom Cleaner', 'primary', 9),
    (v_product_id, 'Toilet Bowl Cleaner Concentrate', 'primary', 10),
    (v_product_id, 'Toilet Cleaner Wholesale India', 'primary', 11),
    (v_product_id, 'Professional Toilet Cleaner', 'primary', 12),
    (v_product_id, 'Toilet Cleaner Supplier India', 'primary', 13),
    (v_product_id, 'Institutional Toilet Cleaner', 'primary', 14);

  -- book11-item-070 (#67): Jute Slipper – 2 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-070' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Jute Slipper – 2 mm', 'Hotel Guest Amenities', 'book11-item-070', 67)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Jute Slipper – 2 mm', category = 'Hotel Guest Amenities', display_order = 67, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-071 (#68): Jute Slipper – 5 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-071' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Jute Slipper – 5 mm', 'Hotel Guest Amenities', 'book11-item-071', 68)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Jute Slipper – 5 mm', category = 'Hotel Guest Amenities', display_order = 68, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-072 (#69): Terry Slipper – 2 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-072' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Terry Slipper – 2 mm', 'Hotel Guest Amenities', 'book11-item-072', 69)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Terry Slipper – 2 mm', category = 'Hotel Guest Amenities', display_order = 69, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-073 (#70): Terry Slipper – 5 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-073' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Terry Slipper – 5 mm', 'Hotel Guest Amenities', 'book11-item-073', 70)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Terry Slipper – 5 mm', category = 'Hotel Guest Amenities', display_order = 70, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-074 (#71): Disposable Slipper – 2 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-074' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Disposable Slipper – 2 mm', 'Hotel Guest Amenities', 'book11-item-074', 71)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Disposable Slipper – 2 mm', category = 'Hotel Guest Amenities', display_order = 71, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-075 (#72): Disposable Slipper – 5 mm
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-075' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('Disposable Slipper – 5 mm', 'Hotel Guest Amenities', 'book11-item-075', 72)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'Disposable Slipper – 5 mm', category = 'Hotel Guest Amenities', display_order = 72, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-076 (#73): SINGLE BED SHEET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-076' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('SINGLE BED SHEET', 'Hotel bed & bath linen', 'book11-item-076', 73)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'SINGLE BED SHEET', category = 'Hotel bed & bath linen', display_order = 73, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '60*90', 0),
    (v_product_id, 'Material', '300TC', 1);

  -- book11-item-077 (#74): SINGLE BEDSHEET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-077' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('SINGLE BEDSHEET', 'Hotel bed & bath linen', 'book11-item-077', 74)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'SINGLE BEDSHEET', category = 'Hotel bed & bath linen', display_order = 74, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '60*90', 0),
    (v_product_id, 'Material', '400TC', 1);

  -- book11-item-078 (#75): BED SHEET SET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-078' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BED SHEET SET', 'Hotel bed & bath linen', 'book11-item-078', 75)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BED SHEET SET', category = 'Hotel bed & bath linen', display_order = 75, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '108 *108', 0),
    (v_product_id, 'Material', '(1+2 ) L1', 1);

  -- book11-item-079 (#76): BED SHEET SET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-079' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BED SHEET SET', 'Hotel bed & bath linen', 'book11-item-079', 76)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BED SHEET SET', category = 'Hotel bed & bath linen', display_order = 76, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '108*108', 0),
    (v_product_id, 'Material', '(1+2) L2', 1);

  -- book11-item-080 (#77): DUVET COVER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-080' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('DUVET COVER', 'Hotel bed & bath linen', 'book11-item-080', 77)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'DUVET COVER', category = 'Hotel bed & bath linen', display_order = 77, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '92* 100', 0),
    (v_product_id, 'Material', '300TC', 1);

  -- book11-item-081 (#78): DUVET COVER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-081' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('DUVET COVER', 'Hotel bed & bath linen', 'book11-item-081', 78)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'DUVET COVER', category = 'Hotel bed & bath linen', display_order = 78, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '92*100', 0),
    (v_product_id, 'Material', '400TC', 1);

  -- book11-item-082 (#79): COMFORTER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-082' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('COMFORTER', 'Hotel bed & bath linen', 'book11-item-082', 79)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'COMFORTER', category = 'Hotel bed & bath linen', display_order = 79, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '(strip ) Double', 0),
    (v_product_id, 'Size', '200gm', 1);

  -- book11-item-083 (#80): COMFORTER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-083' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('COMFORTER', 'Hotel bed & bath linen', 'book11-item-083', 80)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'COMFORTER', category = 'Hotel bed & bath linen', display_order = 80, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', 'MICRO FIBER', 0),
    (v_product_id, 'Size', '200 GM', 1);

  -- book11-item-084 (#81): COMFORTER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-084' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('COMFORTER', 'Hotel bed & bath linen', 'book11-item-084', 81)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'COMFORTER', category = 'Hotel bed & bath linen', display_order = 81, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', '(strip ) Double', 0),
    (v_product_id, 'Size', '300gm', 1);

  -- book11-item-085 (#82): COMFORTER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-085' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('COMFORTER', 'Hotel bed & bath linen', 'book11-item-085', 82)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'COMFORTER', category = 'Hotel bed & bath linen', display_order = 82, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'MICRO FIBER', 0),
    (v_product_id, 'Size', '300 GM', 1);

  -- book11-item-086 (#83): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-086' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-086', 83)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 83, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '400gsm', 1);

  -- book11-item-087 (#84): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-087' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-087', 84)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 84, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '425 GSM', 1);

  -- book11-item-088 (#85): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-088' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-088', 85)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 85, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30 * 60', 0),
    (v_product_id, 'W', '450 GSM', 1);

  -- book11-item-089 (#86): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-089' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-089', 86)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 86, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30 * 60', 0),
    (v_product_id, 'W', '500 GSM', 1);

  -- book11-item-090 (#87): BATH TOWEL (COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-090' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL (COLOR)', 'Hotel bed & bath linen', 'book11-item-090', 87)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL (COLOR)', category = 'Hotel bed & bath linen', display_order = 87, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '500 GSM', 1);

  -- book11-item-091 (#88): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-091' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-091', 88)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 88, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '550 GSM L1', 1);

  -- book11-item-092 (#89): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-092' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-092', 89)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 89, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '600 GSM L2', 1);

  -- book11-item-093 (#90): BATH TOWEL (COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-093' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL (COLOR)', 'Hotel bed & bath linen', 'book11-item-093', 90)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL (COLOR)', category = 'Hotel bed & bath linen', display_order = 90, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '600 GSM L2', 1);

  -- book11-item-094 (#91): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-094' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-094', 91)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 91, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30 *60', 0),
    (v_product_id, 'W', 'WASHED 600GSM L3', 1);

  -- book11-item-095 (#92): BATH TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-095' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH TOWEL', 'Hotel bed & bath linen', 'book11-item-095', 92)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH TOWEL', category = 'Hotel bed & bath linen', display_order = 92, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '30*60', 0),
    (v_product_id, 'W', '100% COTTON 600 GSM L4', 1);

  -- book11-item-096 (#93): POOL TOWER (WHITE)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-096' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('POOL TOWER (WHITE)', 'Hotel bed & bath linen', 'book11-item-096', 93)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'POOL TOWER (WHITE)', category = 'Hotel bed & bath linen', display_order = 93, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '36*72', 0),
    (v_product_id, 'W', '600GM', 1);

  -- book11-item-097 (#94): POOL TOWER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-097' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('POOL TOWER', 'Hotel bed & bath linen', 'book11-item-097', 94)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'POOL TOWER', category = 'Hotel bed & bath linen', display_order = 94, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '36 *72', 0);

  -- book11-item-098 (#95): TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-098' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL', 'Hotel bed & bath linen', 'book11-item-098', 95)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL', category = 'Hotel bed & bath linen', display_order = 95, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '27 * 54', 0),
    (v_product_id, 'W', '350GSM', 1);

  -- book11-item-099 (#96): TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-099' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL', 'Hotel bed & bath linen', 'book11-item-099', 96)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL', category = 'Hotel bed & bath linen', display_order = 96, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '20*40', 0),
    (v_product_id, 'W', '200 GSM', 1);

  -- book11-item-100 (#97): TOWEL (COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-100' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL (COLOR)', 'Hotel bed & bath linen', 'book11-item-100', 97)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL (COLOR)', category = 'Hotel bed & bath linen', display_order = 97, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '20*40', 0),
    (v_product_id, 'W', '200GSM', 1);

  -- book11-item-101 (#98): TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-101' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL', 'Hotel bed & bath linen', 'book11-item-101', 98)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL', category = 'Hotel bed & bath linen', display_order = 98, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*24', 0),
    (v_product_id, 'W', '120GSM', 1);

  -- book11-item-102 (#99): HAND TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-102' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('HAND TOWEL', 'Hotel bed & bath linen', 'book11-item-102', 99)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'HAND TOWEL', category = 'Hotel bed & bath linen', display_order = 99, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*27', 0),
    (v_product_id, 'W', '150GSM', 1);

  -- book11-item-103 (#100): HAND TOWEL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-103' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('HAND TOWEL', 'Hotel bed & bath linen', 'book11-item-103', 100)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'HAND TOWEL', category = 'Hotel bed & bath linen', display_order = 100, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '14 *21', 0),
    (v_product_id, 'W', '75 GSM', 1);

  -- book11-item-104 (#101): TOWEL (WHITE)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-104' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL (WHITE)', 'Hotel bed & bath linen', 'book11-item-104', 101)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL (WHITE)', category = 'Hotel bed & bath linen', display_order = 101, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*24', 0),
    (v_product_id, 'W', '100GSM', 1);

  -- book11-item-105 (#102): TOWEL (COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-105' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('TOWEL (COLOR)', 'Hotel bed & bath linen', 'book11-item-105', 102)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'TOWEL (COLOR)', category = 'Hotel bed & bath linen', display_order = 102, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*24', 0),
    (v_product_id, 'W', '120GSM', 1);

  -- book11-item-106 (#103): FACE TOWEL (WHITE)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-106' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('FACE TOWEL (WHITE)', 'Hotel bed & bath linen', 'book11-item-106', 103)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'FACE TOWEL (WHITE)', category = 'Hotel bed & bath linen', display_order = 103, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '12*12', 0),
    (v_product_id, 'W', '50', 1);

  -- book11-item-107 (#104): FACE TOWEL (COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-107' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('FACE TOWEL (COLOR)', 'Hotel Guest Amenities', 'book11-item-107', 104)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'FACE TOWEL (COLOR)', category = 'Hotel Guest Amenities', display_order = 104, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '12*12', 0),
    (v_product_id, 'W', '50GSM', 1);

  -- book11-item-108 (#105): BATH ROBE
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-108' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH ROBE', 'Hotel bed & bath linen', 'book11-item-108', 105)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH ROBE', category = 'Hotel bed & bath linen', display_order = 105, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'WAFFELS', 0);

  -- book11-item-109 (#106): BATH ROBE
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-109' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH ROBE', 'Hotel bed & bath linen', 'book11-item-109', 106)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH ROBE', category = 'Hotel bed & bath linen', display_order = 106, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'TERRY', 0);

  -- book11-item-110 (#107): FLOOR RUNNER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-110' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('FLOOR RUNNER', 'Hotel bed & bath linen', 'book11-item-110', 107)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'FLOOR RUNNER', category = 'Hotel bed & bath linen', display_order = 107, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-111 (#108): DOOR MAT5%
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-111' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('DOOR MAT5%', 'Hotel bed & bath linen', 'book11-item-111', 108)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'DOOR MAT5%', category = 'Hotel bed & bath linen', display_order = 108, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-112 (#109): BATH MAT
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-112' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH MAT', 'Hotel bed & bath linen', 'book11-item-112', 109)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH MAT', category = 'Hotel bed & bath linen', display_order = 109, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '20*30', 0),
    (v_product_id, 'W', '300GSM', 1);

  -- book11-item-113 (#110): BATH MAT(COLOR)
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-113' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BATH MAT(COLOR)', 'Hotel bed & bath linen', 'book11-item-113', 110)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BATH MAT(COLOR)', category = 'Hotel bed & bath linen', display_order = 110, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '20*30', 0),
    (v_product_id, 'W', '300GSM', 1);

  -- book11-item-114 (#111): MATTRESS PROTECTOR
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-114' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('MATTRESS PROTECTOR', 'Hotel bed & bath linen', 'book11-item-114', 111)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'MATTRESS PROTECTOR', category = 'Hotel bed & bath linen', display_order = 111, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '36 * 78', 0),
    (v_product_id, 'Specification', 'TERRY', 1);

  -- book11-item-115 (#112): MATTRESS PROTECTOR
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-115' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('MATTRESS PROTECTOR', 'Hotel bed & bath linen', 'book11-item-115', 112)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'MATTRESS PROTECTOR', category = 'Hotel bed & bath linen', display_order = 112, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '72*78', 0),
    (v_product_id, 'Specification', 'TERRY', 1);

  -- book11-item-116 (#113): BED RUNNER SET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-116' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BED RUNNER SET', 'Hotel bed & bath linen', 'book11-item-116', 113)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BED RUNNER SET', category = 'Hotel bed & bath linen', display_order = 113, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'WITH 2 COUSHIN COVER L1', 0);

  -- book11-item-117 (#114): BED RUNNER SET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-117' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BED RUNNER SET', 'Hotel bed & bath linen', 'book11-item-117', 114)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BED RUNNER SET', category = 'Hotel bed & bath linen', display_order = 114, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Q', 'SILK QUILTED', 0),
    (v_product_id, 'Specification', 'WITH 2 COUSHIN COVER L1', 1);

  -- book11-item-118 (#115): BED RUNNER SET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-118' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('BED RUNNER SET', 'Hotel bed & bath linen', 'book11-item-118', 115)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'BED RUNNER SET', category = 'Hotel bed & bath linen', display_order = 115, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Q', 'DIGITAL PRINTED', 0),
    (v_product_id, 'Specification', 'WITH 2 COUSHIN COVER L1', 1);

  -- book11-item-119 (#116): ELECTRIC KETTLE
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-119' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('ELECTRIC KETTLE', 'Hotel bed & bath linen', 'book11-item-119', 116)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'ELECTRIC KETTLE', category = 'Hotel bed & bath linen', display_order = 116, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'PEGION', 0);

  -- book11-item-120 (#117): KETTLE TRAY - LARGE
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-120' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('KETTLE TRAY - LARGE', 'Hotel bed & bath linen', 'book11-item-120', 117)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'KETTLE TRAY - LARGE', category = 'Hotel bed & bath linen', display_order = 117, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-121 (#118): KETTLE TRAY - SMALL
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-121' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('KETTLE TRAY - SMALL', 'Hotel bed & bath linen', 'book11-item-121', 118)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'KETTLE TRAY - SMALL', category = 'Hotel bed & bath linen', display_order = 118, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-122 (#119): MATTRESS TOPPER 5%
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-122' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('MATTRESS TOPPER 5%', 'Hotel bed & bath linen', 'book11-item-122', 119)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'MATTRESS TOPPER 5%', category = 'Hotel bed & bath linen', display_order = 119, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-123 (#120): POLAR FLEECE BLANKET
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-123' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('POLAR FLEECE BLANKET', 'Hotel bed & bath linen', 'book11-item-123', 120)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'POLAR FLEECE BLANKET', category = 'Hotel bed & bath linen', display_order = 120, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;

  -- book11-item-124 (#121): PILLOW
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-124' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('PILLOW', 'Hotel bed & bath linen', 'book11-item-124', 121)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'PILLOW', category = 'Hotel bed & bath linen', display_order = 121, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Company', 'RELINCE', 0),
    (v_product_id, 'Specification', 'FIBER', 1);

  -- book11-item-125 (#122): PILLOW
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-125' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('PILLOW', 'Hotel bed & bath linen', 'book11-item-125', 122)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'PILLOW', category = 'Hotel bed & bath linen', display_order = 122, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', 'IMPORTED INDORAMA', 0);

  -- book11-item-126 (#123): CUSHION
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-126' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('CUSHION', 'Hotel bed & bath linen', 'book11-item-126', 123)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'CUSHION', category = 'Hotel bed & bath linen', display_order = 123, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*16', 0),
    (v_product_id, 'Specification', 'FIBER RELINCE L1', 1);

  -- book11-item-127 (#124): CUSHION
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-127' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('CUSHION', 'Hotel bed & bath linen', 'book11-item-127', 124)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'CUSHION', category = 'Hotel bed & bath linen', display_order = 124, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '16*16', 0),
    (v_product_id, 'Specification', 'L2', 1);

  -- book11-item-128 (#125): COMFORTER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-128' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('COMFORTER', 'Hotel bed & bath linen', 'book11-item-128', 125)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'COMFORTER', category = 'Hotel bed & bath linen', display_order = 125, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Specification', '(STRIP) DOUBLE', 0);

  -- book11-item-129 (#126): DUVET COVER
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-129' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('DUVET COVER', 'Hotel bed & bath linen', 'book11-item-129', 126)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'DUVET COVER', category = 'Hotel bed & bath linen', display_order = 126, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '92 *100', 0),
    (v_product_id, 'Specification', '300TC', 1);

  -- book11-item-130 (#127): PILLOW COVERS
  SELECT id INTO v_product_id FROM public.products WHERE import_ref = 'book11-item-130' LIMIT 1;
  IF v_product_id IS NULL THEN
    INSERT INTO public.products (name, category, import_ref, display_order)
    VALUES ('PILLOW COVERS', 'Hotel bed & bath linen', 'book11-item-130', 127)
    RETURNING id INTO v_product_id;
  ELSE
    UPDATE public.products
    SET name = 'PILLOW COVERS', category = 'Hotel bed & bath linen', display_order = 127, updated_at = now()
    WHERE id = v_product_id;
  END IF;

  DELETE FROM public.product_images WHERE product_id = v_product_id;
  DELETE FROM public.product_keywords WHERE product_id = v_product_id;
  DELETE FROM public.product_details WHERE product_id = v_product_id;
  INSERT INTO public.product_details (product_id, detail_key, detail_value, sort_order) VALUES
    (v_product_id, 'Size', '20*30', 0),
    (v_product_id, 'Specification', '300TC', 1);

END $$;

COMMIT;
