-- AUTO-GENERATED IDEMPOTENT CATALOG SEED DATA (CATEGORIES, PAYMENT METHODS, PRODUCTS, SKUS, IMAGES)
DO $$
DECLARE
  v_cat_id BIGINT;
  v_prod_id BIGINT;
  v_min_price NUMERIC(15, 2);
BEGIN
  -- 1. Seed Categories idempotently
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Quần Áo', 'quan-ao', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Thời Trang', 'thoi-trang', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Thiết Bị Điện Tử', 'thiet-bi-dien-tu', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Thể Thao', 'the-thao', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Điện Thoại & Phụ Kiện', 'dien-thoai-phu-kien', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Máy Tính & Laptop', 'may-tinh-laptop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Gia Dụng & Đời Sống', 'gia-dung-doi-song', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Mỹ Phẩm & Sắc Đẹp', 'my-pham-sac-dep', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Giày Dép & Phụ Kiện', 'giay-dep-phu-kien', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Đồng Hồ & Trang Sức', 'dong-ho-trang-suc', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Sách & Văn Phòng Phẩm', 'sach-van-phong-pham', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Mẹ & Bé', 'me-va-be', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES ('Bách Hóa Online', 'bach-hoa-online', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;

  -- 2. Seed Payment Methods idempotently
  INSERT INTO payment_methods (name, code, is_deleted, created_at, created_by)
  VALUES ('Thanh toán trực tiếp', 'COD', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (code) DO NOTHING;

  INSERT INTO payment_methods (name, code, is_deleted, created_at, created_by)
  VALUES ('Thanh toán online', 'SEPAY', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (code) DO NOTHING;

  -- 3. Remove legacy variantless dummy benchmark products (H00001..H10000) without orders/reviews
  DELETE FROM products
  WHERE name ~ ' - Mã H[0-9]+$'
    AND NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = products.id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = products.id);

  -- Soft-delete Swagger test SKU 'string' so it does not skew min_price sorting
  UPDATE product_variants
  SET is_deleted = true, updated_at = CURRENT_TIMESTAMP, updated_by = 'system'
  WHERE sku = 'string' AND is_deleted = false;

  -- Clean up any empty duplicate product rows that lack variants and reviews
  DELETE FROM product_images pi
  WHERE NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = pi.product_id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = pi.product_id);

  DELETE FROM products p
  WHERE NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = p.id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = p.id);

  -- Fix example.com placeholder thumbnail on legacy product #1 if present
  UPDATE products
  SET thumbnail_url = 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop'
  WHERE thumbnail_url LIKE '%example.com%';

  -- ========================================================
  -- Product: Áo Thun Nam Cotton 100% (Xả Kho Sale 50%)
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Thun Nam Cotton 100% (Xả Kho Sale 50%)'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Thun Nam Cotton 100% (Xả Kho Sale 50%)',
      'Áo thun nam cổ tròn chất liệu cotton 100% thấm hút mồ hôi vượt trội, co giãn 4 chiều thoải mái suốt ngày dài.',
      v_cat_id,
      'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop',
      4.8,
      85,
      129000,
      320,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ATN-COTTON-TRANG-M', '{"Màu sắc":"Trắng","Kích cỡ":"M"}'::jsonb, 129000, 50, 200, 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ATN-COTTON-TRANG-L', '{"Màu sắc":"Trắng","Kích cỡ":"L"}'::jsonb, 129000, 45, 200, 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ATN-COTTON-DEN-M', '{"Màu sắc":"Đen","Kích cỡ":"M"}'::jsonb, 135000, 60, 200, 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Quần Jean Nam Ống Rộng Phong Cách Hàn Quốc
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Quần Jean Nam Ống Rộng Phong Cách Hàn Quốc'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Quần Jean Nam Ống Rộng Phong Cách Hàn Quốc',
      'Quần jean nam dáng suông ống rộng trẻ trung, chất denim cotton dày dặn nhưng mềm mại, dễ phối áo thun và sơ mi.',
      v_cat_id,
      'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop',
      4.7,
      64,
      325000,
      210,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JEAN-NAM-XANH-29', '{"Màu sắc":"Xanh Indigo","Kích cỡ":"29"}'::jsonb, 325000, 35, 520, 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JEAN-NAM-XANH-30', '{"Màu sắc":"Xanh Indigo","Kích cỡ":"30"}'::jsonb, 325000, 40, 540, 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JEAN-NAM-DEN-31', '{"Màu sắc":"Đen Wash","Kích cỡ":"31"}'::jsonb, 345000, 30, 550, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Khoác Bomber Unisex Chống Nước Form Rộng
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Khoác Bomber Unisex Chống Nước Form Rộng'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Khoác Bomber Unisex Chống Nước Form Rộng',
      'Áo khoác bomber 2 lớp trượt nước nhẹ, cản gió hiệu quả, thiết kế unisex phù hợp cho cả nam và nữ.',
      v_cat_id,
      'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop',
      4.7,
      42,
      320000,
      110,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AK-BOMBER-DEN-L', '{"Màu sắc":"Đen","Kích cỡ":"L"}'::jsonb, 320000, 30, 450, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AK-BOMBER-REU-XL', '{"Màu sắc":"Xanh Rêu","Kích cỡ":"XL"}'::jsonb, 340000, 25, 450, 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BOMBER-GRN-L', '{"Màu sắc":"Xanh Rêu","Kích cỡ":"L"}'::jsonb, 340000, 20, 450, 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Polo Nam Cổ Bẻ Vải Pique Co Giãn Cao Cấp
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Polo Nam Cổ Bẻ Vải Pique Co Giãn Cao Cấp'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Polo Nam Cổ Bẻ Vải Pique Co Giãn Cao Cấp',
      'Áo polo nam dệt mắt chim thoáng khí, giữ form cổ áo cứng cáp sau nhiều lần giặt, lịch sự và năng động.',
      v_cat_id,
      'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop',
      4.8,
      96,
      195000,
      410,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'POLO-BLACK-M', '{"Màu sắc":"Đen","Size":"M"}'::jsonb, 195000, 50, 200, 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'POLO-WHITE-L', '{"Màu sắc":"Trắng","Size":"L"}'::jsonb, 195000, 40, 200, 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'POLO-NAVY-XL', '{"Màu sắc":"Xanh Navy","Size":"XL"}'::jsonb, 215000, 25, 200, 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Sơ Mi Nam Oxford Dài Tay Cao Cấp Chống Nhăn
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Sơ Mi Nam Oxford Dài Tay Cao Cấp Chống Nhăn'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Sơ Mi Nam Oxford Dài Tay Cao Cấp Chống Nhăn',
      'Chất liệu vải Oxford 100% cotton dệt chéo cao cấp, thoáng mát, thấm hút mồ hôi tốt. Thiết kế form regular fit trẻ trung, phù hợp cả đi làm công sở lẫn đi chơi dạo phố.',
      v_cat_id,
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop',
      4.8,
      142,
      289000,
      580,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-OXFORD-TRANG-M', '{"Màu sắc":"Trắng","Kích cỡ":"M"}'::jsonb, 289000, 45, 250, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-OXFORD-TRANG-L', '{"Màu sắc":"Trắng","Kích cỡ":"L"}'::jsonb, 289000, 40, 250, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-OXFORD-XANH-M', '{"Màu sắc":"Xanh Pastel","Kích cỡ":"M"}'::jsonb, 299000, 35, 250, 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-OXFORD-XANH-L', '{"Màu sắc":"Xanh Pastel","Kích cỡ":"L"}'::jsonb, 299000, 30, 250, 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1603252109303-2751441dd157?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1603252109303-2751441dd157?w=600&auto=format&fit=crop', 2, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Quần Jogger Nam Nỉ Bông Co Giãn Thể Thao
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Quần Jogger Nam Nỉ Bông Co Giãn Thể Thao'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Quần Jogger Nam Nỉ Bông Co Giãn Thể Thao',
      'Quần Jogger thể thao chất liệu nỉ da cá dệt dày dặn, giữ ấm tốt nhưng không bí bách. Bo gấu co giãn năng động, túi hai bên có khóa kéo tiện lợi.',
      v_cat_id,
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop',
      4.7,
      95,
      199000,
      340,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JG-NI-XAM-M', '{"Màu sắc":"Xám Khói","Kích cỡ":"M"}'::jsonb, 199000, 60, 350, 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JG-NI-XAM-L', '{"Màu sắc":"Xám Khói","Kích cỡ":"L"}'::jsonb, 199000, 50, 350, 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'JG-NI-DEN-L', '{"Màu sắc":"Đen Đậm","Kích cỡ":"L"}'::jsonb, 215000, 70, 350, 'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Len Cổ Lọ Nam Dệt Kim Phong Cách Hàn Quốc
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'quan-ao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Len Cổ Lọ Nam Dệt Kim Phong Cách Hàn Quốc'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Len Cổ Lọ Nam Dệt Kim Phong Cách Hàn Quốc',
      'Chất len lông thỏ mềm mượt, không xù lông, giữ ấm vượt trội trong mùa đông lạnh, dễ phối cùng blazer hoặc áo măng tô.',
      v_cat_id,
      'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop',
      4.9,
      68,
      275000,
      210,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AL-COLO-KEM-L', '{"Màu sắc":"Kem Be","Kích cỡ":"L"}'::jsonb, 275000, 35, 400, 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AL-COLO-DEN-L', '{"Màu sắc":"Đen","Kích cỡ":"L"}'::jsonb, 275000, 40, 400, 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AL-COLO-XANH-M', '{"Màu sắc":"Xanh Rêu","Kích cỡ":"M"}'::jsonb, 289000, 30, 390, 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Sơ Mi Nữ Lụa Satin Dài Tay Công Sở
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thoi-trang' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Sơ Mi Nữ Lụa Satin Dài Tay Công Sở'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Sơ Mi Nữ Lụa Satin Dài Tay Công Sở',
      'Áo sơ mi nữ lụa satin rủ nhẹ mềm mượt, ít nhăn, mang lại vẻ thanh lịch nơi công sở.',
      v_cat_id,
      'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop',
      4.9,
      64,
      220000,
      240,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-SATIN-BE-S', '{"Màu sắc":"Màu Be","Kích cỡ":"S"}'::jsonb, 220000, 40, 250, 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SM-SATIN-TRANG-M', '{"Màu sắc":"Trắng Tinh Khôi","Kích cỡ":"M"}'::jsonb, 235000, 35, 250, 'https://images.unsplash.com/photo-1589810635657-232948472d98?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SOMILUA-PNK-S', '{"Màu sắc":"Hồng Pastel","Kích cỡ":"S"}'::jsonb, 220000, 25, 180, 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1589810635657-232948472d98?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1589810635657-232948472d98?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Váy Đầm Maxi Đi Biển Họa Tiết Vintage
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thoi-trang' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Váy Đầm Maxi Đi Biển Họa Tiết Vintage'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Váy Đầm Maxi Đi Biển Họa Tiết Vintage',
      'Đầm maxi chất voan tơ nhẹ bay bổng, hai lớp lót kín đáo, tôn vòng eo thon gọn cho những chuyến du lịch.',
      v_cat_id,
      'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop',
      4.6,
      29,
      280000,
      85,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'VD-MAXI-HOA-M', '{"Họa tiết":"Hoa Nhí Vàng","Kích cỡ":"Freesize"}'::jsonb, 280000, 20, 300, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAXI-FLOWER-M', '{"Họa tiết":"Hoa Vintage","Kích cỡ":"M"}'::jsonb, 280000, 45, 250, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAXI-YELLOW-M', '{"Họa tiết":"Vàng Nắng","Kích cỡ":"M"}'::jsonb, 295000, 20, 250, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Túi Xách Nữ Đeo Chéo Da PU Cao Cấp
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thoi-trang' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Túi Xách Nữ Đeo Chéo Da PU Cao Cấp'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Túi Xách Nữ Đeo Chéo Da PU Cao Cấp',
      'Túi xách nữ da PU mềm mịn chống trầy, khóa kim loại mạ vàng tinh tế, đựng vừa điện thoại, ví và mỹ phẩm cá nhân.',
      v_cat_id,
      'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop',
      4.8,
      115,
      195000,
      450,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'TX-CHEO-PU-DEN', '{"Màu sắc":"Đen Huyền Bí"}'::jsonb, 195000, 50, 350, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'TX-CHEO-PU-NAU', '{"Màu sắc":"Nâu Bò Vintage"}'::jsonb, 195000, 40, 350, 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'TUI-DA-CREAM', '{"Màu sắc":"Kem Be"}'::jsonb, 210000, 25, 350, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Áo Blazer Nữ 2 Lớp Form Rộng Chuẩn Hàn Quốc
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thoi-trang' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Áo Blazer Nữ 2 Lớp Form Rộng Chuẩn Hàn Quốc'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Áo Blazer Nữ 2 Lớp Form Rộng Chuẩn Hàn Quốc',
      'Áo vest blazer nữ thiết kế thanh lịch 2 lớp lót lụa mềm mại, đứng form tôn dáng, thích hợp đi làm và dạo phố.',
      v_cat_id,
      'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop',
      4.9,
      215,
      389000,
      890,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BLAZER-BE-S', '{"Màu sắc":"Be Nude","Kích cỡ":"S"}'::jsonb, 389000, 30, 500, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BLAZER-BE-M', '{"Màu sắc":"Be Nude","Kích cỡ":"M"}'::jsonb, 389000, 25, 500, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BLAZER-DEN-M', '{"Màu sắc":"Đen Sang Trọng","Kích cỡ":"M"}'::jsonb, 399000, 40, 500, 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Chân Váy Chữ A Lưng Cao Xếp Ly Tôn Dáng
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thoi-trang' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Chân Váy Chữ A Lưng Cao Xếp Ly Tôn Dáng'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Chân Váy Chữ A Lưng Cao Xếp Ly Tôn Dáng',
      'Chân váy chữ A chất vải tuyết mưa cao cấp không bai xù, có quần trong bảo hộ kín đáo giúp tự tin di chuyển.',
      v_cat_id,
      'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop',
      4.8,
      84,
      175000,
      430,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CV-CHUA-DEN-S', '{"Màu sắc":"Đen","Kích cỡ":"S"}'::jsonb, 175000, 50, 200, 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CV-CHUA-DEN-M', '{"Màu sắc":"Đen","Kích cỡ":"M"}'::jsonb, 175000, 45, 200, 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CV-CHUA-NAU-M', '{"Màu sắc":"Nâu Tây","Kích cỡ":"M"}'::jsonb, 185000, 35, 200, 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Tai Nghe Bluetooth Chống Ồn Chủ Động Sony WH-1000XM5
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thiet-bi-dien-tu' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Tai Nghe Bluetooth Chống Ồn Chủ Động Sony WH-1000XM5'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Tai Nghe Bluetooth Chống Ồn Chủ Động Sony WH-1000XM5',
      'Tai nghe chụp tai hàng đầu với công nghệ chống ồn Auto NC Optimizer, pin 30 giờ, âm thanh Hi-Res Audio chuẩn phòng thu.',
      v_cat_id,
      'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop',
      5,
      310,
      7990000,
      620,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SONY-XM5-BLACK', '{"Màu sắc":"Đen Huyền Bí"}'::jsonb, 7990000, 20, 250, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SONY-XM5-SILVER', '{"Màu sắc":"Bạc Ánh Kim"}'::jsonb, 7990000, 15, 250, 'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SONY-XM5-MIDNIGHT', '{"Màu sắc":"Xanh Midnight"}'::jsonb, 8190000, 12, 250, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Bàn Phím Cơ Không Dây RGB Hot-Swap Gasket Mount
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thiet-bi-dien-tu' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Bàn Phím Cơ Không Dây RGB Hot-Swap Gasket Mount'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Bàn Phím Cơ Không Dây RGB Hot-Swap Gasket Mount',
      'Bàn phím cơ layout 75% gọn gàng, kết nối 3 chế độ, switch Linear/Tactile đã lube sẵn, pin 4000mAh dùng nhiều tuần.',
      v_cat_id,
      'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop',
      4.9,
      180,
      1250000,
      520,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'KB-GASKET-RED-SW', '{"Switch":"Red Switch (Êm)","Màu case":"Trắng Xanh"}'::jsonb, 1250000, 40, 950, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'KB-GASKET-BROWN-SW', '{"Switch":"Brown Switch (Khấc nhẹ)","Màu case":"Đen Nhám"}'::jsonb, 1290000, 35, 950, 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'KB-GASKET-BLUE-SW', '{"Switch":"Blue Switch (Clicky)","Màu case":"Xám Khoáng"}'::jsonb, 1250000, 25, 950, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Loa Bluetooth Di Động Marshall Emberton II Âm Thanh 360
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'thiet-bi-dien-tu' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Loa Bluetooth Di Động Marshall Emberton II Âm Thanh 360'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Loa Bluetooth Di Động Marshall Emberton II Âm Thanh 360',
      'Loa không dây nhỏ gọn công suất mạnh mẽ, âm thanh True Stereophonic đặc trưng Marshall, chống nước IP67.',
      v_cat_id,
      'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop',
      4.9,
      165,
      3690000,
      380,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MS-EMBERTON-BLACK-BRASS', '{"Màu sắc":"Đen Viền Vàng Kim"}'::jsonb, 3690000, 25, 700, 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MS-EMBERTON-CREAM', '{"Màu sắc":"Kem Cổ Điển"}'::jsonb, 3790000, 20, 700, 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MS-EMBERTON-SAGE', '{"Màu sắc":"Xanh Ngọc Rừng"}'::jsonb, 3890000, 14, 700, 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Vợt Cầu Lông Yonex Astrox 88D Pro Full Carbon Chính Hãng
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'the-thao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Vợt Cầu Lông Yonex Astrox 88D Pro Full Carbon Chính Hãng'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Vợt Cầu Lông Yonex Astrox 88D Pro Full Carbon Chính Hãng',
      'Dòng vợt tấn công uy lực dành cho người chơi cầu lông từ phong trào tới chuyên nghiệp, khung Namd trợ lực cực tốt.',
      v_cat_id,
      'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop',
      4.9,
      78,
      3790000,
      190,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YNX-88D-3U', '{"Trọng lượng":"3U (88g)","Độ căng":"11.5kg"}'::jsonb, 3850000, 15, 88, 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YNX-88D-4U', '{"Trọng lượng":"4U (83g)","Độ căng":"11kg"}'::jsonb, 3790000, 20, 83, 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YNX-88D-4U-STRUNG', '{"Trọng lượng":"4U (Kèm Cước BG65)","Độ căng":"11kg"}'::jsonb, 3990000, 12, 95, 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Thảm Tập Yoga Chống Trượt TPE 8mm Kèm Đường Kẻ Định Tuyến
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'the-thao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Thảm Tập Yoga Chống Trượt TPE 8mm Kèm Đường Kẻ Định Tuyến'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Thảm Tập Yoga Chống Trượt TPE 8mm Kèm Đường Kẻ Định Tuyến',
      'Thảm Yoga chất liệu TPE thân thiện môi trường, đàn hồi vượt trội, chống trơn trượt và hỗ trợ vạch định tuyến.',
      v_cat_id,
      'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop',
      4.8,
      130,
      219000,
      670,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'THAM-YOGA-TIM', '{"Màu sắc":"Tím Violet","Độ dày":"8mm"}'::jsonb, 219000, 40, 900, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'THAM-YOGA-XANH', '{"Màu sắc":"Xanh Cốm","Độ dày":"8mm"}'::jsonb, 219000, 50, 900, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'THAM-YOGA-10MM-DEN', '{"Màu sắc":"Đen Than","Độ dày":"10mm"}'::jsonb, 259000, 30, 1100, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Bình Nước Thể Thao Giữ Nhiệt Inox 304 Cách Nhiệt Chân Không
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'the-thao' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Bình Nước Thể Thao Giữ Nhiệt Inox 304 Cách Nhiệt Chân Không'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Bình Nước Thể Thao Giữ Nhiệt Inox 304 Cách Nhiệt Chân Không',
      'Bình giữ nhiệt thép không gỉ 304 an toàn thực phẩm, giữ lạnh tới 24 giờ và giữ nóng 12 giờ cho tập gym, chạy bộ.',
      v_cat_id,
      'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop',
      4.9,
      88,
      249000,
      510,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BINH-NHIET-750-REU', '{"Dung tích":"750ml","Màu sắc":"Xanh Rêu"}'::jsonb, 249000, 60, 380, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BINH-NHIET-1000-DEN', '{"Dung tích":"1000ml","Màu sắc":"Đen Nhám"}'::jsonb, 289000, 45, 460, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BINH-NHIET-1000-KEM', '{"Dung tích":"1000ml","Màu sắc":"Kem Sữa"}'::jsonb, 289000, 35, 460, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Điện Thoại Apple iPhone 15 Pro Max 256GB Khung Titan
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dien-thoai-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Điện Thoại Apple iPhone 15 Pro Max 256GB Khung Titan'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Điện Thoại Apple iPhone 15 Pro Max 256GB Khung Titan',
      'Chip A17 Pro mạnh mẽ, khung viền Titan siêu bền nhẹ, màn hình Super Retina XDR ProMotion 120Hz và camera tiềm vọng 5x.',
      v_cat_id,
      'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop',
      5,
      420,
      28990000,
      1250,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'IP15PM-256GB-NATURAL', '{"Màu sắc":"Titan Tự Nhiên","Dung lượng":"256GB"}'::jsonb, 28990000, 30, 221, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'IP15PM-256GB-BLACK', '{"Màu sắc":"Titan Đen","Dung lượng":"256GB"}'::jsonb, 28990000, 25, 221, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'IP15PM-512GB-BLUE', '{"Màu sắc":"Titan Xanh","Dung lượng":"512GB"}'::jsonb, 33990000, 15, 221, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Điện Thoại Samsung Galaxy S24 Ultra 5G AI Thông Minh
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dien-thoai-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Điện Thoại Samsung Galaxy S24 Ultra 5G AI Thông Minh'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Điện Thoại Samsung Galaxy S24 Ultra 5G AI Thông Minh',
      'Galaxy AI thông minh, bút S-Pen tích hợp, camera mắt thần bóng đêm 200MP và chip Snapdragon 8 Gen 3 for Galaxy.',
      v_cat_id,
      'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop',
      4.9,
      350,
      26990000,
      980,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SS-S24U-256GB-XAM', '{"Màu sắc":"Xám Titan","Dung lượng":"256GB"}'::jsonb, 26990000, 25, 232, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SS-S24U-512GB-DEN', '{"Màu sắc":"Đen Titan","Dung lượng":"512GB"}'::jsonb, 30990000, 20, 232, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SS-S24U-1TB-TIM', '{"Màu sắc":"Tím Titan","Dung lượng":"1TB"}'::jsonb, 36490000, 10, 232, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Củ Sạc Nhanh Anker GaNPrime 65W 3 Cổng Tiện Lợi
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dien-thoai-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Củ Sạc Nhanh Anker GaNPrime 65W 3 Cổng Tiện Lợi'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Củ Sạc Nhanh Anker GaNPrime 65W 3 Cổng Tiện Lợi',
      'Công nghệ bán dẫn GaN siêu nhỏ gọn, 2 cổng Type-C và 1 cổng USB-A sạc đồng thời MacBook, iPad và điện thoại.',
      v_cat_id,
      'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop',
      4.9,
      280,
      790000,
      1400,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANKER-GAN-65W-DEN', '{"Màu sắc":"Đen Nhám","Công suất":"65W"}'::jsonb, 790000, 80, 130, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANKER-GAN-65W-TRANG', '{"Màu sắc":"Trắng Tinh Khôi","Công suất":"65W"}'::jsonb, 790000, 60, 130, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANKER-GAN-100W-DEN', '{"Màu sắc":"Đen Nhám","Công suất":"100W"}'::jsonb, 1190000, 35, 175, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Pin Sạc Dự Phòng Không Dây Từ Tính MagSafe 10.000mAh
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dien-thoai-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Pin Sạc Dự Phòng Không Dây Từ Tính MagSafe 10.000mAh'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Pin Sạc Dự Phòng Không Dây Từ Tính MagSafe 10.000mAh',
      'Hít nam châm chắc chắn chuẩn MagSafe, sạc không dây 15W và sạc nhanh PD 20W, màn hình LED hiển thị % pin.',
      v_cat_id,
      'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop',
      4.8,
      190,
      490000,
      890,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PB-MAGSAFE-10K-XAM', '{"Màu sắc":"Xám Không Gian","Dung lượng":"10000mAh"}'::jsonb, 490000, 50, 210, 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PB-MAGSAFE-10K-TRANG', '{"Màu sắc":"Trắng Ngọc Trai","Dung lượng":"10000mAh"}'::jsonb, 490000, 45, 210, 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PB-MAGSAFE-20K-DEN', '{"Màu sắc":"Đen Titan","Dung lượng":"20000mAh"}'::jsonb, 690000, 30, 320, 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Apple MacBook Air 13.6 inch M3 (16GB RAM / 256GB SSD)
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'may-tinh-laptop' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Apple MacBook Air 13.6 inch M3 (16GB RAM / 256GB SSD)'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Apple MacBook Air 13.6 inch M3 (16GB RAM / 256GB SSD)',
      'Thiết kế nhôm nguyên khối siêu mỏng nhẹ 1.24kg, chip Apple M3 xử lý mượt mà đồ họa và lập trình, pin lên đến 18 tiếng.',
      v_cat_id,
      'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop',
      5,
      180,
      27990000,
      490,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MBA-M3-16-256-MIDNIGHT', '{"Màu sắc":"Midnight (Xanh Đen)","Bộ nhớ":"16GB RAM - 256GB SSD"}'::jsonb, 27990000, 15, 1240, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MBA-M3-16-256-STARLIGHT', '{"Màu sắc":"Starlight (Ánh Sao)","Bộ nhớ":"16GB RAM - 256GB SSD"}'::jsonb, 27990000, 20, 1240, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MBA-M3-16-512-SPACEGRAY', '{"Màu sắc":"Xám Không Gian","Bộ nhớ":"16GB RAM - 512GB SSD"}'::jsonb, 32990000, 12, 1240, 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600&auto=format&fit=crop', 1, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Laptop Gaming ASUS ROG Zephyrus G16 OLED Core Ultra 9
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'may-tinh-laptop' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Laptop Gaming ASUS ROG Zephyrus G16 OLED Core Ultra 9'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Laptop Gaming ASUS ROG Zephyrus G16 OLED Core Ultra 9',
      'Cỗ máy gaming mỏng nhẹ màn hình ROG Nebula OLED 2.5K 240Hz, card đồ họa RTX mạnh mẽ cân mọi tựa game AAA và đồ họa.',
      v_cat_id,
      'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop',
      4.9,
      65,
      46990000,
      140,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ROG-G16-RTX4060-16GB', '{"Cấu hình":"Ultra 7 / 16GB RAM / 1TB / RTX 4060","Màu sắc":"Eclipse Gray"}'::jsonb, 46990000, 12, 1850, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ROG-G16-RTX4070-32GB', '{"Cấu hình":"Ultra 9 / 32GB RAM / 1TB / RTX 4070","Màu sắc":"Eclipse Gray"}'::jsonb, 54990000, 10, 1850, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ROG-G16-RTX4080-WHT', '{"Cấu hình":"Ultra 9 / 32GB RAM / 2TB / RTX 4080","Màu sắc":"Platinum White"}'::jsonb, 65990000, 6, 1900, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Màn Hình Đồ Họa Chuyên Nghiệp Dell UltraSharp 27 Inch 4K IPS
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'may-tinh-laptop' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Màn Hình Đồ Họa Chuyên Nghiệp Dell UltraSharp 27 Inch 4K IPS'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Màn Hình Đồ Họa Chuyên Nghiệp Dell UltraSharp 27 Inch 4K IPS',
      'Độ phủ màu 100% sRGB và 98% DCI-P3 chuẩn xác cho thiết kế, chỉnh sửa ảnh phim, tích hợp USB-C Hub sạc ngược 90W.',
      v_cat_id,
      'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop',
      4.9,
      110,
      9490000,
      280,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELL-U2724DE-QHD', '{"Kích thước":"27 inch 2K 120Hz","Cổng kết nối":"Type-C 90W Hub"}'::jsonb, 9490000, 25, 6200, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELL-U2723QE-4K', '{"Kích thước":"27 inch 4K IPS Black","Cổng kết nối":"Type-C 90W Hub"}'::jsonb, 12890000, 20, 6500, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELL-U3223QE-4K', '{"Kích thước":"32 inch 4K IPS Black","Cổng kết nối":"Type-C 90W Hub"}'::jsonb, 19890000, 10, 8200, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Nồi Chiên Không Dầu Điện Tử Philips 6.2 Lít XXL Rapid Air
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'gia-dung-doi-song' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Nồi Chiên Không Dầu Điện Tử Philips 6.2 Lít XXL Rapid Air'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Nồi Chiên Không Dầu Điện Tử Philips 6.2 Lít XXL Rapid Air',
      'Công nghệ Rapid Air giảm 90% dầu mỡ thừa, bảng điều khiển cảm ứng 7 chương trình nấu, lòng nồi chống dính dễ vệ sinh.',
      v_cat_id,
      'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop',
      4.8,
      230,
      1990000,
      760,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PHILIPS-NCKD-4L1-DEN', '{"Màu sắc":"Đen Bóng","Dung tích":"4.1L"}'::jsonb, 1990000, 40, 4500, 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PHILIPS-NCKD-6L2-DEN', '{"Màu sắc":"Đen Bóng","Dung tích":"6.2L"}'::jsonb, 2690000, 35, 5500, 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'PHILIPS-NCKD-6L2-BAC', '{"Màu sắc":"Bạc Titan","Dung tích":"6.2L"}'::jsonb, 2790000, 25, 5500, 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Robot Hút Bụi Lau Nhà Tự Giặt Giẻ Dreame L20 Ultra
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'gia-dung-doi-song' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Robot Hút Bụi Lau Nhà Tự Giặt Giẻ Dreame L20 Ultra'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Robot Hút Bụi Lau Nhà Tự Giặt Giẻ Dreame L20 Ultra',
      'Cánh tay robot MopExtend tiếp cận sát chân tường, lực hút 7000Pa, trạm sạc tự giặt giẻ nước nóng và sấy khô.',
      v_cat_id,
      'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop',
      5,
      95,
      18990000,
      180,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DREAME-L20U-TRANG', '{"Màu sắc":"Trắng Tinh Tế","Phiên bản":"Tiêu Chuẩn"}'::jsonb, 18990000, 15, 12000, 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DREAME-L20U-DEN', '{"Màu sắc":"Đen Obsidian","Phiên bản":"Tiêu Chuẩn"}'::jsonb, 19290000, 12, 12000, 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DREAME-L20U-FULL', '{"Màu sắc":"Trắng Tinh Tế","Phiên bản":"Kèm Bộ Phụ Kiện 1 Năm"}'::jsonb, 20490000, 8, 13200, 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Máy Pha Cà Phê Tự Động DeLonghi Magnifica S Nhập Khẩu Ý
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'gia-dung-doi-song' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Máy Pha Cà Phê Tự Động DeLonghi Magnifica S Nhập Khẩu Ý'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Máy Pha Cà Phê Tự Động DeLonghi Magnifica S Nhập Khẩu Ý',
      'Thưởng thức Espresso và Cappuccino chuẩn Ý tại nhà chỉ với một nút bấm, cối xay hạt thép không gỉ 13 cấp độ.',
      v_cat_id,
      'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop',
      4.9,
      140,
      14500000,
      230,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELONGHI-ECAM-DEN', '{"Màu sắc":"Đen Bạc Cổ Điển"}'::jsonb, 14500000, 12, 9000, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELONGHI-ECAM-SILVER', '{"Màu sắc":"Bạc Inox Cao Cấp"}'::jsonb, 15200000, 10, 9000, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DELONGHI-ECAM-PRO', '{"Màu sắc":"Đen Bạc (Kèm Ca Sữa & Hạt)"}'::jsonb, 15990000, 8, 9800, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Serum Phục Hồi Và Làm Sáng Da La Roche-Posay Hyalu B5 30ml
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'my-pham-sac-dep' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Serum Phục Hồi Và Làm Sáng Da La Roche-Posay Hyalu B5 30ml'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Serum Phục Hồi Và Làm Sáng Da La Roche-Posay Hyalu B5 30ml',
      'Công thức 2 loại Hyaluronic Acid nguyên chất, Vitamin B5 và Madecassoside giúp phục hồi hàng rào bảo vệ da căng mịn.',
      v_cat_id,
      'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop',
      4.9,
      490,
      490000,
      2100,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LRP-HYALU-B5-15ML', '{"Dung tích":"15ml Mini"}'::jsonb, 490000, 80, 90, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LRP-HYALU-B5-30ML', '{"Dung tích":"30ml Tiêu Chuẩn"}'::jsonb, 890000, 100, 150, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LRP-HYALU-B5-50ML', '{"Dung tích":"50ml Tiết Kiệm"}'::jsonb, 1290000, 60, 200, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Kem Chống Nắng Kiềm Dầu Anessa Perfect UV Milk SPF50+ PA++++
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'my-pham-sac-dep' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Kem Chống Nắng Kiềm Dầu Anessa Perfect UV Milk SPF50+ PA++++'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Kem Chống Nắng Kiềm Dầu Anessa Perfect UV Milk SPF50+ PA++++',
      'Sữa chống nắng Nhật Bản với công nghệ Auto Booster chống trôi nước và mồ hôi cực tốt, nâng tông tự nhiên.',
      v_cat_id,
      'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop',
      4.9,
      620,
      225000,
      3400,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANESSA-GOLD-20ML', '{"Dung tích":"20ml Du Lịch","Kết cấu":"Dạng Sữa"}'::jsonb, 225000, 90, 45, 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANESSA-GOLD-60ML', '{"Dung tích":"60ml Tiêu Chuẩn","Kết cấu":"Dạng Sữa"}'::jsonb, 545000, 150, 90, 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'ANESSA-GOLD-90G-GEL', '{"Dung tích":"90g Dưỡng Ẩm","Kết cấu":"Dạng Gel"}'::jsonb, 590000, 70, 120, 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Son Thỏi Lì Cao Cấp YSL Rouge Pur Couture The Slim Velvet
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'my-pham-sac-dep' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Son Thỏi Lì Cao Cấp YSL Rouge Pur Couture The Slim Velvet'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Son Thỏi Lì Cao Cấp YSL Rouge Pur Couture The Slim Velvet',
      'Thiết kế thỏi vuông sang trọng của Yves Saint Laurent, chất son mịn như nhung matte không khô môi.',
      v_cat_id,
      'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop',
      4.9,
      310,
      960000,
      1100,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YSL-SLIM-301', '{"Mã màu":"301 Nude Pulsion (Cam Đất)"}'::jsonb, 960000, 40, 40, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YSL-SLIM-302', '{"Mã màu":"302 Brown No Way Back (Đỏ Đất)"}'::jsonb, 980000, 50, 40, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'YSL-SLIM-21', '{"Mã màu":"21 Rouge Paradoxe (Đỏ Thuần)"}'::jsonb, 1020000, 35, 40, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Giày Thể Thao Sneaker Nike Air Force 1 '07 All White
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'giay-dep-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Giày Thể Thao Sneaker Nike Air Force 1 ''07 All White'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Giày Thể Thao Sneaker Nike Air Force 1 ''07 All White',
      'Biểu tượng sneaker kinh điển, da thật cao cấp êm ái, đế đệm Air thoải mái trong từng bước chân cả ngày.',
      v_cat_id,
      'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop',
      5,
      410,
      2690000,
      1650,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'NIKE-AF1-WHT-40', '{"Màu sắc":"Trắng Toàn Bộ","Kích cỡ":"40 EU"}'::jsonb, 2690000, 30, 800, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'NIKE-AF1-WHT-41', '{"Màu sắc":"Trắng Toàn Bộ","Kích cỡ":"41 EU"}'::jsonb, 2690000, 35, 800, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'NIKE-AF1-WHT-42', '{"Màu sắc":"Trắng Toàn Bộ","Kích cỡ":"42 EU"}'::jsonb, 2790000, 25, 800, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Giày Chạy Bộ Nam Nữ Siêu Nhẹ Siêu Êm Đàn Hồi
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'giay-dep-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Giày Chạy Bộ Nam Nữ Siêu Nhẹ Siêu Êm Đàn Hồi'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Giày Chạy Bộ Nam Nữ Siêu Nhẹ Siêu Êm Đàn Hồi',
      'Thân giày vải dệt Flyknit thoáng khí tản nhiệt tốt, đệm bọt Boost hoàn trả năng lượng tối ưu bảo vệ khớp gối.',
      v_cat_id,
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop',
      4.8,
      180,
      820000,
      720,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'RUN-SHOES-DO-40', '{"Màu sắc":"Đỏ Nổi Bật","Kích cỡ":"40"}'::jsonb, 820000, 35, 580, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'RUN-SHOES-DO-41', '{"Màu sắc":"Đỏ Nổi Bật","Kích cỡ":"41"}'::jsonb, 850000, 30, 600, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'RUN-SHOES-DO-42', '{"Màu sắc":"Đỏ Nổi Bật","Kích cỡ":"42"}'::jsonb, 850000, 20, 600, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Giày Da Lười Loafer Nam Công Sở Da Bò Nguyên Tấm
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'giay-dep-phu-kien' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Giày Da Lười Loafer Nam Công Sở Da Bò Nguyên Tấm'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Giày Da Lười Loafer Nam Công Sở Da Bò Nguyên Tấm',
      'Thiết kế Penny Loafer sang trọng, da bò thật nguyên tấm mềm mại không đau gót, đế cao su đúc chống trượt êm chân.',
      v_cat_id,
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop',
      4.9,
      92,
      1190000,
      310,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LOAFER-DEN-40', '{"Màu sắc":"Đen Bóng","Kích cỡ":"40 EU"}'::jsonb, 1190000, 25, 750, 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LOAFER-DEN-41', '{"Màu sắc":"Đen Bóng","Kích cỡ":"41 EU"}'::jsonb, 1190000, 30, 750, 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'LOAFER-NAU-42', '{"Màu sắc":"Nâu Patina","Kích cỡ":"42 EU"}'::jsonb, 1250000, 20, 750, 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Đồng Hồ Nam Cơ Tự Động Seiko 5 Sports Automatic Kính Hardlex
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dong-ho-trang-suc' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Đồng Hồ Nam Cơ Tự Động Seiko 5 Sports Automatic Kính Hardlex'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Đồng Hồ Nam Cơ Tự Động Seiko 5 Sports Automatic Kính Hardlex',
      'Bộ máy tự động 4R36 24 chân kính, trữ cót 41 giờ, chống nước 10 ATM, mặt kính Hardlex chống xước và kim dạ quang.',
      v_cat_id,
      'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop',
      4.9,
      135,
      5490000,
      360,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SEIKO5-DEN-THEP', '{"Mặt số":"Mặt Đen","Dây":"Thép Không Gỉ 316L"}'::jsonb, 5490000, 20, 145, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SEIKO5-XANH-THEP', '{"Mặt số":"Mặt Xanh Biển","Dây":"Thép Không Gỉ 316L"}'::jsonb, 5490000, 15, 145, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SEIKO5-EMERALD-GOLD', '{"Mặt số":"Mặt Xanh Ngọc Vàng","Dây":"Thép Mạ PVD"}'::jsonb, 6190000, 10, 148, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Đồng Hồ Thông Minh Apple Watch Series 9 GPS Viền Nhôm
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dong-ho-trang-suc' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Đồng Hồ Thông Minh Apple Watch Series 9 GPS Viền Nhôm'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Đồng Hồ Thông Minh Apple Watch Series 9 GPS Viền Nhôm',
      'Chip S9 SiP với thao tác Double Tap tiện lợi, đo SpO2, ECG và theo dõi giấc ngủ chi tiết từng giai đoạn.',
      v_cat_id,
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop',
      4.9,
      260,
      9290000,
      790,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AW-S9-41-MIDNIGHT', '{"Kích thước":"41mm","Màu sắc":"Midnight (Nhôm Tối)"}'::jsonb, 9290000, 25, 32, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AW-S9-45-STARLIGHT', '{"Kích thước":"45mm","Màu sắc":"Starlight (Nhôm Ánh Sao)"}'::jsonb, 9990000, 20, 39, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'AW-S9-45-LTE-BLACK', '{"Kích thước":"45mm LTE","Màu sắc":"Đen Graphite"}'::jsonb, 11490000, 12, 41, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Vòng Cổ Bạc 925 Đính Đá Swarovski Sang Trọng Thanh Lịch
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'dong-ho-trang-suc' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Vòng Cổ Bạc 925 Đính Đá Swarovski Sang Trọng Thanh Lịch'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Vòng Cổ Bạc 925 Đính Đá Swarovski Sang Trọng Thanh Lịch',
      'Chất liệu bạc Ý S925 mạ bạch kim sáng bóng chống xỉn màu, mặt đá cắt giác tinh xảo kèm hộp nhung quà tặng.',
      v_cat_id,
      'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop',
      4.9,
      74,
      480000,
      290,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'VONG-BAC-40CM-TRANG', '{"Độ dài dây":"40cm","Màu đá":"Trắng Pha Lê"}'::jsonb, 480000, 35, 35, 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'VONG-BAC-45CM-NGOC', '{"Độ dài dây":"45cm","Màu đá":"Xanh Lục Bảo"}'::jsonb, 520000, 25, 38, 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'VONG-BAC-45CM-GOLD', '{"Độ dài dây":"45cm (Mạ Vàng 18K)","Màu đá":"Champagne"}'::jsonb, 590000, 20, 40, 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Sách Atomic Habits - Thay Đổi Tí Hon Hiệu Quả Bất Ngờ (Tái Bản)
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'sach-van-phong-pham' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Sách Atomic Habits - Thay Đổi Tí Hon Hiệu Quả Bất Ngờ (Tái Bản)'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Sách Atomic Habits - Thay Đổi Tí Hon Hiệu Quả Bất Ngờ (Tái Bản)',
      'Cuốn sách bán chạy toàn cầu của James Clear chia sẻ phương pháp khoa học xây dựng thói quen tốt bền bỉ mỗi ngày.',
      v_cat_id,
      'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop',
      5,
      580,
      159000,
      3800,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BOOK-ATOMIC-HABITS-BIA-MEM', '{"Phiên bản":"Bìa Mềm Tay Gấp"}'::jsonb, 159000, 150, 450, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BOOK-ATOMIC-HABITS-BIA-CUNG', '{"Phiên bản":"Bìa Cứng Đặc Biệt (Kèm Bookmark)"}'::jsonb, 239000, 80, 650, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BOOK-ATOMIC-HABITS-ENGLISH', '{"Phiên bản":"Bản Tiếng Anh Nhập Khẩu"}'::jsonb, 320000, 40, 520, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Bút Ký Kim Loại Khắc Tên Cao Cấp Kèm Hộp Đựng Sang Trọng
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'sach-van-phong-pham' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Bút Ký Kim Loại Khắc Tên Cao Cấp Kèm Hộp Đựng Sang Trọng'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Bút Ký Kim Loại Khắc Tên Cao Cấp Kèm Hộp Đựng Sang Trọng',
      'Vỏ hợp kim nguyên khối sơn tĩnh điện phủ bóng chống trầy, ngòi mực gel bi lăn nhập khẩu Đức viết trơn êm.',
      v_cat_id,
      'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop',
      4.8,
      95,
      185000,
      410,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BUT-KY-DEN-VANG', '{"Màu thân":"Đen Cài Vàng Kim","Ngòi":"0.5mm Mực Đen"}'::jsonb, 185000, 60, 120, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BUT-KY-XANH-BAC', '{"Màu thân":"Xanh Ngọc Cài Bạc","Ngòi":"0.5mm Mực Xanh"}'::jsonb, 195000, 45, 120, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'BUT-KY-VANG-CHAMPAGNE', '{"Màu thân":"Vàng Champagne (Kèm Hộp Gỗ)","Ngòi":"0.7mm"}'::jsonb, 245000, 30, 210, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Sổ Tay Bìa Da PU Cao Cấp Khổ A5 Giấy Kem Chống Lóa 200 Trang
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'sach-van-phong-pham' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Sổ Tay Bìa Da PU Cao Cấp Khổ A5 Giấy Kem Chống Lóa 200 Trang'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Sổ Tay Bìa Da PU Cao Cấp Khổ A5 Giấy Kem Chống Lóa 200 Trang',
      'Bìa da PU dập chìm tinh tế, giấy định lượng 100gsm dày dặn không thấm mực sang trang, có dây cài bút tiện lợi.',
      v_cat_id,
      'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop',
      4.9,
      62,
      125000,
      270,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SO-A5-XANH-NGOC', '{"Màu bìa":"Xanh Ngọc Đậm","Ruột giấy":"Kẻ Ngang"}'::jsonb, 125000, 70, 320, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SO-A5-NAU-DA', '{"Màu bìa":"Nâu Bò Cổ Điển","Ruột giấy":"Chấm DotGrid"}'::jsonb, 129000, 55, 320, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SO-A4-DEN-LUX', '{"Màu bìa":"Đen Tuyền Khổ A4","Ruột giấy":"Kẻ Ngang"}'::jsonb, 175000, 40, 510, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Xe Đẩy Em Bé Gấp Gọn Siêu Nhẹ Đi Máy Bay Du Lịch
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'me-va-be' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Xe Đẩy Em Bé Gấp Gọn Siêu Nhẹ Đi Máy Bay Du Lịch'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Xe Đẩy Em Bé Gấp Gọn Siêu Nhẹ Đi Máy Bay Du Lịch',
      'Trọng lượng chỉ 4.8kg gấp gọn bằng một tay mang lên khoang máy bay, lưng ghế ngả đa nấc 100° - 175°, mái che UV 50+.',
      v_cat_id,
      'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop',
      4.9,
      110,
      1450000,
      320,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'XE-DAY-XAM', '{"Màu sắc":"Xám Ghi Cao Cấp","Phiên bản":"Tiêu Chuẩn"}'::jsonb, 1450000, 20, 4800, 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'XE-DAY-HONG', '{"Màu sắc":"Hồng Pastel","Phiên bản":"Tiêu Chuẩn"}'::jsonb, 1450000, 15, 4800, 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'XE-DAY-XANH-FULL', '{"Màu sắc":"Xanh Olive","Phiên bản":"Kèm Màn Chống Muỗi & Đệm Mát"}'::jsonb, 1620000, 12, 5200, 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Máy Tiệt Trùng Sấy Khô Khử Mùi Bình Sữa Bằng Tia UVC Đa Năng
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'me-va-be' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Máy Tiệt Trùng Sấy Khô Khử Mùi Bình Sữa Bằng Tia UVC Đa Năng'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Máy Tiệt Trùng Sấy Khô Khử Mùi Bình Sữa Bằng Tia UVC Đa Năng',
      'Khử khuẩn tia UVC 360 độ tiêu diệt 99.9% vi khuẩn, dung tích lớn để vừa 12 bình sữa cùng phụ kiện ăn dặm.',
      v_cat_id,
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop',
      4.9,
      145,
      1890000,
      450,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAY-TIET-TRUNG-UVC-TRANG', '{"Màu sắc":"Trắng Sữa","Dung tích":"18L"}'::jsonb, 1890000, 25, 3500, 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAY-TIET-TRUNG-UVC-BE', '{"Màu sắc":"Kem Be","Dung tích":"18L"}'::jsonb, 1890000, 20, 3500, 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAY-TIET-TRUNG-UVC-24L', '{"Màu sắc":"Trắng Sữa","Dung tích":"24L Bản Gia Đình"}'::jsonb, 2390000, 14, 4200, 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Địu Em Bé Trợ Lực 4 Tư Thế Vải Lưới Thoáng Khí Chống Gù
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'me-va-be' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Địu Em Bé Trợ Lực 4 Tư Thế Vải Lưới Thoáng Khí Chống Gù'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Địu Em Bé Trợ Lực 4 Tư Thế Vải Lưới Thoáng Khí Chống Gù',
      'Thiết kế chữ M chuẩn công thái học bảo vệ khớp háng cho bé từ 3-36 tháng, đệm vai bản rộng giúp mẹ bế lâu không mỏi.',
      v_cat_id,
      'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop',
      4.8,
      73,
      460000,
      260,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DIU-EM-BE-XAM', '{"Màu sắc":"Xám Nhạt","Loại":"Vải Lưới Mát"}'::jsonb, 460000, 35, 550, 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DIU-EM-BE-XANH', '{"Màu sắc":"Xanh Mint","Loại":"Vải Lưới Mát"}'::jsonb, 460000, 30, 550, 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'DIU-EM-BE-KEM-ORGANIC', '{"Màu sắc":"Kem Sữa","Loại":"Cotton Organic Cao Cấp"}'::jsonb, 540000, 22, 580, 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Cà Phê Hạt Rang Mộc Arabica Cầu Đất Thượng Hạng 500g
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'bach-hoa-online' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Cà Phê Hạt Rang Mộc Arabica Cầu Đất Thượng Hạng 500g'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Cà Phê Hạt Rang Mộc Arabica Cầu Đất Thượng Hạng 500g',
      '100% hạt Arabica tuyển chọn từ cao nguyên Cầu Đất Đà Lạt độ cao 1.600m, hương hoa quả dịu nhẹ, hậu vị ngọt sâu.',
      v_cat_id,
      'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop',
      5,
      320,
      185000,
      1850,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CAFE-ARABICA-HAT-500G', '{"Quy cách":"Hạt Nguyên Chất Rang Mộc","Khối lượng":"500g"}'::jsonb, 185000, 80, 520, 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CAFE-ARABICA-XAY-500G', '{"Quy cách":"Bột Xay Pha Phin / Máy","Khối lượng":"500g"}'::jsonb, 185000, 100, 520, 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'CAFE-ARABICA-HAT-1KG', '{"Quy cách":"Hạt Nguyên Chất Tiết Kiệm","Khối lượng":"1kg"}'::jsonb, 345000, 45, 1050, 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Set 5 Hộp Hạt Dinh Dưỡng Cao Cấp Nhập Khẩu (Hạt Óc Chó, Macca, Hạnh Nhân)
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'bach-hoa-online' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Set 5 Hộp Hạt Dinh Dưỡng Cao Cấp Nhập Khẩu (Hạt Óc Chó, Macca, Hạnh Nhân)'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Set 5 Hộp Hạt Dinh Dưỡng Cao Cấp Nhập Khẩu (Hạt Óc Chó, Macca, Hạnh Nhân)',
      'Hạt dinh dưỡng sấy giòn tự nhiên không tẩm ướp đường muối, giàu chất chống oxy hóa và Omega 3-6 tốt cho tim mạch.',
      v_cat_id,
      'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop',
      4.9,
      210,
      195000,
      940,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SET-HAT-3-HOP-250G', '{"Quy cách":"Set 3 Hũ x 250g Dùng Thử"}'::jsonb, 195000, 60, 900, 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SET-HAT-5-HOP-500G', '{"Quy cách":"Set 5 Hũ x 500g"}'::jsonb, 420000, 45, 2600, 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'SET-HAT-VIP-5-HOP', '{"Quy cách":"Hộp Quà Biếu Cao Cấp 5 Hũ"}'::jsonb, 520000, 25, 2800, 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- ========================================================
  -- Product: Mật Ong Hoa Rừng Tây Bắc Nguyên Chất Thu Hoạch Tự Nhiên
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = 'bach-hoa-online' LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = 'Mật Ong Hoa Rừng Tây Bắc Nguyên Chất Thu Hoạch Tự Nhiên'
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      'Mật Ong Hoa Rừng Tây Bắc Nguyên Chất Thu Hoạch Tự Nhiên',
      'Mật ong hoa rừng tự nhiên sánh mịn, thơm dịu giàu vitamin và khoáng chất giúp tăng sức đề kháng, đẹp da mỗi sáng.',
      v_cat_id,
      'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop',
      4.9,
      158,
      245000,
      620,
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop' ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;

  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAT-ONG-RUNG-500ML', '{"Dung tích":"Chai Thủy Tinh 500ml"}'::jsonb, 245000, 70, 750, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAT-ONG-RUNG-1000ML', '{"Dung tích":"Chai Thủy Tinh 1 Lít"}'::jsonb, 450000, 40, 1450, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, 'MAT-ONG-COMBO-CHANH', '{"Dung tích":"Hũ 500ml Kèm Tắc Sấy Mật"}'::jsonb, 295000, 30, 880, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop' AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop', 0, false, CURRENT_TIMESTAMP, 'system');
  END IF;

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;

  -- 4. Keep PostgreSQL sequences in sync
  PERFORM setval(pg_get_serial_sequence('categories', 'id'), COALESCE((SELECT MAX(id) FROM categories), 1));
  PERFORM setval(pg_get_serial_sequence('payment_methods', 'id'), COALESCE((SELECT MAX(id) FROM payment_methods), 1));
  PERFORM setval(pg_get_serial_sequence('products', 'id'), COALESCE((SELECT MAX(id) FROM products), 1));
  PERFORM setval(pg_get_serial_sequence('product_variants', 'id'), COALESCE((SELECT MAX(id) FROM product_variants), 1));
  PERFORM setval(pg_get_serial_sequence('product_images', 'id'), COALESCE((SELECT MAX(id) FROM product_images), 1));
END $$;
