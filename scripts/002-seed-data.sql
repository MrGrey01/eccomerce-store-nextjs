-- Seed data for eCommerce database

-- Insert genders
INSERT INTO genders (label, slug) VALUES
  ('Men', 'men'),
  ('Women', 'women'),
  ('Unisex', 'unisex'),
  ('Kids', 'kids')
ON CONFLICT (slug) DO NOTHING;

-- Insert colors
INSERT INTO colors (name, slug, hex_code) VALUES
  ('Black', 'black', '#000000'),
  ('White', 'white', '#FFFFFF'),
  ('Navy', 'navy', '#1E3A5F'),
  ('Gray', 'gray', '#6B7280'),
  ('Red', 'red', '#DC2626'),
  ('Blue', 'blue', '#2563EB'),
  ('Green', 'green', '#16A34A'),
  ('Brown', 'brown', '#92400E'),
  ('Beige', 'beige', '#D4C4A8'),
  ('Pink', 'pink', '#EC4899')
ON CONFLICT (slug) DO NOTHING;

-- Insert sizes
INSERT INTO sizes (name, slug, sort_order) VALUES
  ('XS', 'xs', 1),
  ('S', 's', 2),
  ('M', 'm', 3),
  ('L', 'l', 4),
  ('XL', 'xl', 5),
  ('XXL', 'xxl', 6),
  ('6', '6', 10),
  ('7', '7', 11),
  ('8', '8', 12),
  ('9', '9', 13),
  ('10', '10', 14),
  ('11', '11', 15),
  ('12', '12', 16)
ON CONFLICT (slug) DO NOTHING;

-- Insert brands
INSERT INTO brands (name, slug, logo_url) VALUES
  ('Nike', 'nike', NULL),
  ('Adidas', 'adidas', NULL),
  ('Puma', 'puma', NULL),
  ('New Balance', 'new-balance', NULL),
  ('Levi''s', 'levis', NULL),
  ('Zara', 'zara', NULL),
  ('H&M', 'hm', NULL),
  ('Uniqlo', 'uniqlo', NULL)
ON CONFLICT (slug) DO NOTHING;

-- Insert categories
INSERT INTO categories (name, slug, parent_id) VALUES
  ('Clothing', 'clothing', NULL),
  ('Shoes', 'shoes', NULL),
  ('Accessories', 'accessories', NULL),
  ('Sportswear', 'sportswear', NULL)
ON CONFLICT (slug) DO NOTHING;

-- Insert subcategories
INSERT INTO categories (name, slug, parent_id) VALUES
  ('T-Shirts', 't-shirts', (SELECT id FROM categories WHERE slug = 'clothing')),
  ('Jeans', 'jeans', (SELECT id FROM categories WHERE slug = 'clothing')),
  ('Jackets', 'jackets', (SELECT id FROM categories WHERE slug = 'clothing')),
  ('Dresses', 'dresses', (SELECT id FROM categories WHERE slug = 'clothing')),
  ('Sneakers', 'sneakers', (SELECT id FROM categories WHERE slug = 'shoes')),
  ('Boots', 'boots', (SELECT id FROM categories WHERE slug = 'shoes')),
  ('Sandals', 'sandals', (SELECT id FROM categories WHERE slug = 'shoes')),
  ('Bags', 'bags', (SELECT id FROM categories WHERE slug = 'accessories')),
  ('Watches', 'watches', (SELECT id FROM categories WHERE slug = 'accessories'))
ON CONFLICT (slug) DO NOTHING;

-- Insert products
INSERT INTO products (name, slug, description, base_price, compare_at_price, brand_id, category_id, gender_id, is_featured, is_new, status) VALUES
  (
    'Air Max 90 Essential',
    'air-max-90-essential',
    'The Nike Air Max 90 stays true to its OG running roots with the iconic Waffle sole, stitched overlays and classic TPU accents.',
    129.99,
    159.99,
    (SELECT id FROM brands WHERE slug = 'nike'),
    (SELECT id FROM categories WHERE slug = 'sneakers'),
    (SELECT id FROM genders WHERE slug = 'unisex'),
    true,
    true,
    'active'
  ),
  (
    'Ultraboost 22',
    'ultraboost-22',
    'Experience epic energy with the Adidas Ultraboost 22. Responsive cushioning and a supportive fit make every run feel effortless.',
    189.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'adidas'),
    (SELECT id FROM categories WHERE slug = 'sneakers'),
    (SELECT id FROM genders WHERE slug = 'men'),
    true,
    false,
    'active'
  ),
  (
    '501 Original Fit Jeans',
    '501-original-fit-jeans',
    'The original blue jean since 1873. The iconic straight fit with signature button fly.',
    79.99,
    98.00,
    (SELECT id FROM brands WHERE slug = 'levis'),
    (SELECT id FROM categories WHERE slug = 'jeans'),
    (SELECT id FROM genders WHERE slug = 'men'),
    true,
    false,
    'active'
  ),
  (
    'RS-X Reinvention',
    'rs-x-reinvention',
    'Bold colors and bulky design define the PUMA RS-X. Featuring RS cushioning technology for ultimate comfort.',
    109.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'puma'),
    (SELECT id FROM categories WHERE slug = 'sneakers'),
    (SELECT id FROM genders WHERE slug = 'unisex'),
    false,
    true,
    'active'
  ),
  (
    'Fresh Foam 1080v12',
    'fresh-foam-1080v12',
    'Premium cushioning meets premium style. The Fresh Foam 1080v12 delivers plush comfort mile after mile.',
    164.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'new-balance'),
    (SELECT id FROM categories WHERE slug = 'sneakers'),
    (SELECT id FROM genders WHERE slug = 'women'),
    false,
    true,
    'active'
  ),
  (
    'Oversized Graphic Tee',
    'oversized-graphic-tee',
    'Relaxed fit cotton t-shirt with bold graphic print. Perfect for casual everyday wear.',
    29.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'zara'),
    (SELECT id FROM categories WHERE slug = 't-shirts'),
    (SELECT id FROM genders WHERE slug = 'unisex'),
    false,
    false,
    'active'
  ),
  (
    'Slim Fit Chino Pants',
    'slim-fit-chino-pants',
    'Versatile slim-fit chinos crafted from premium cotton twill. A wardrobe essential.',
    49.99,
    59.99,
    (SELECT id FROM brands WHERE slug = 'hm'),
    (SELECT id FROM categories WHERE slug = 'clothing'),
    (SELECT id FROM genders WHERE slug = 'men'),
    false,
    false,
    'active'
  ),
  (
    'HEATTECH Ultra Warm Jacket',
    'heattech-ultra-warm-jacket',
    'Stay warm with UNIQLO innovative HEATTECH technology. Lightweight yet incredibly warm.',
    129.99,
    149.99,
    (SELECT id FROM brands WHERE slug = 'uniqlo'),
    (SELECT id FROM categories WHERE slug = 'jackets'),
    (SELECT id FROM genders WHERE slug = 'unisex'),
    true,
    false,
    'active'
  ),
  (
    'Classic Leather Sneakers',
    'classic-leather-sneakers',
    'Timeless leather sneakers with clean lines and premium materials. Perfect for any occasion.',
    89.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'adidas'),
    (SELECT id FROM categories WHERE slug = 'sneakers'),
    (SELECT id FROM genders WHERE slug = 'men'),
    false,
    false,
    'active'
  ),
  (
    'Ribbed Knit Sweater',
    'ribbed-knit-sweater',
    'Soft ribbed knit sweater in premium merino wool blend. Cozy and stylish.',
    69.99,
    89.99,
    (SELECT id FROM brands WHERE slug = 'hm'),
    (SELECT id FROM categories WHERE slug = 'clothing'),
    (SELECT id FROM genders WHERE slug = 'women'),
    false,
    true,
    'active'
  ),
  (
    'High-Rise Skinny Jeans',
    'high-rise-skinny-jeans',
    'Flattering high-rise skinny jeans with stretch for all-day comfort.',
    68.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'levis'),
    (SELECT id FROM categories WHERE slug = 'jeans'),
    (SELECT id FROM genders WHERE slug = 'women'),
    true,
    false,
    'active'
  ),
  (
    'Tech Fleece Hoodie',
    'tech-fleece-hoodie',
    'Nike Tech Fleece delivers lightweight warmth without extra bulk. Modern design for everyday wear.',
    109.99,
    NULL,
    (SELECT id FROM brands WHERE slug = 'nike'),
    (SELECT id FROM categories WHERE slug = 'clothing'),
    (SELECT id FROM genders WHERE slug = 'men'),
    true,
    true,
    'active'
  );

-- Insert product variants
INSERT INTO product_variants (product_id, sku, color_id, size_id, price_adjustment, stock_quantity, is_default) VALUES
  -- Air Max 90 variants
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), 'AM90-BLK-9', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = '9'), 0, 25, true),
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), 'AM90-BLK-10', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = '10'), 0, 18, false),
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), 'AM90-WHT-9', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '9'), 0, 22, false),
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), 'AM90-WHT-10', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '10'), 0, 15, false),
  
  -- Ultraboost variants
  ((SELECT id FROM products WHERE slug = 'ultraboost-22'), 'UB22-BLK-9', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = '9'), 0, 30, true),
  ((SELECT id FROM products WHERE slug = 'ultraboost-22'), 'UB22-BLK-10', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = '10'), 0, 28, false),
  ((SELECT id FROM products WHERE slug = 'ultraboost-22'), 'UB22-NAV-9', (SELECT id FROM colors WHERE slug = 'navy'), (SELECT id FROM sizes WHERE slug = '9'), 0, 20, false),
  
  -- 501 Jeans variants
  ((SELECT id FROM products WHERE slug = '501-original-fit-jeans'), '501-BLU-32', (SELECT id FROM colors WHERE slug = 'blue'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 45, true),
  ((SELECT id FROM products WHERE slug = '501-original-fit-jeans'), '501-BLU-34', (SELECT id FROM colors WHERE slug = 'blue'), (SELECT id FROM sizes WHERE slug = 'l'), 0, 40, false),
  ((SELECT id FROM products WHERE slug = '501-original-fit-jeans'), '501-BLK-32', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 35, false),
  
  -- RS-X variants
  ((SELECT id FROM products WHERE slug = 'rs-x-reinvention'), 'RSX-WHT-8', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '8'), 0, 20, true),
  ((SELECT id FROM products WHERE slug = 'rs-x-reinvention'), 'RSX-WHT-9', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '9'), 0, 18, false),
  
  -- Fresh Foam variants
  ((SELECT id FROM products WHERE slug = 'fresh-foam-1080v12'), 'FF1080-GRY-7', (SELECT id FROM colors WHERE slug = 'gray'), (SELECT id FROM sizes WHERE slug = '7'), 0, 15, true),
  ((SELECT id FROM products WHERE slug = 'fresh-foam-1080v12'), 'FF1080-GRY-8', (SELECT id FROM colors WHERE slug = 'gray'), (SELECT id FROM sizes WHERE slug = '8'), 0, 12, false),
  ((SELECT id FROM products WHERE slug = 'fresh-foam-1080v12'), 'FF1080-PNK-7', (SELECT id FROM colors WHERE slug = 'pink'), (SELECT id FROM sizes WHERE slug = '7'), 0, 10, false),
  
  -- Graphic Tee variants
  ((SELECT id FROM products WHERE slug = 'oversized-graphic-tee'), 'OGT-BLK-M', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 100, true),
  ((SELECT id FROM products WHERE slug = 'oversized-graphic-tee'), 'OGT-BLK-L', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'l'), 0, 85, false),
  ((SELECT id FROM products WHERE slug = 'oversized-graphic-tee'), 'OGT-WHT-M', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 90, false),
  
  -- Chino Pants variants
  ((SELECT id FROM products WHERE slug = 'slim-fit-chino-pants'), 'CHINO-BGE-M', (SELECT id FROM colors WHERE slug = 'beige'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 50, true),
  ((SELECT id FROM products WHERE slug = 'slim-fit-chino-pants'), 'CHINO-BGE-L', (SELECT id FROM colors WHERE slug = 'beige'), (SELECT id FROM sizes WHERE slug = 'l'), 0, 45, false),
  ((SELECT id FROM products WHERE slug = 'slim-fit-chino-pants'), 'CHINO-NVY-M', (SELECT id FROM colors WHERE slug = 'navy'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 40, false),
  
  -- HEATTECH Jacket variants
  ((SELECT id FROM products WHERE slug = 'heattech-ultra-warm-jacket'), 'HTJ-BLK-M', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 30, true),
  ((SELECT id FROM products WHERE slug = 'heattech-ultra-warm-jacket'), 'HTJ-BLK-L', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'l'), 0, 25, false),
  ((SELECT id FROM products WHERE slug = 'heattech-ultra-warm-jacket'), 'HTJ-NVY-M', (SELECT id FROM colors WHERE slug = 'navy'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 20, false),
  
  -- Classic Leather variants
  ((SELECT id FROM products WHERE slug = 'classic-leather-sneakers'), 'CLS-WHT-9', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '9'), 0, 35, true),
  ((SELECT id FROM products WHERE slug = 'classic-leather-sneakers'), 'CLS-WHT-10', (SELECT id FROM colors WHERE slug = 'white'), (SELECT id FROM sizes WHERE slug = '10'), 0, 30, false),
  ((SELECT id FROM products WHERE slug = 'classic-leather-sneakers'), 'CLS-BLK-9', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = '9'), 0, 28, false),
  
  -- Ribbed Knit Sweater variants
  ((SELECT id FROM products WHERE slug = 'ribbed-knit-sweater'), 'RKS-BGE-S', (SELECT id FROM colors WHERE slug = 'beige'), (SELECT id FROM sizes WHERE slug = 's'), 0, 25, true),
  ((SELECT id FROM products WHERE slug = 'ribbed-knit-sweater'), 'RKS-BGE-M', (SELECT id FROM colors WHERE slug = 'beige'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 30, false),
  ((SELECT id FROM products WHERE slug = 'ribbed-knit-sweater'), 'RKS-GRY-S', (SELECT id FROM colors WHERE slug = 'gray'), (SELECT id FROM sizes WHERE slug = 's'), 0, 20, false),
  
  -- High-Rise Skinny Jeans variants
  ((SELECT id FROM products WHERE slug = 'high-rise-skinny-jeans'), 'HRSJ-BLU-S', (SELECT id FROM colors WHERE slug = 'blue'), (SELECT id FROM sizes WHERE slug = 's'), 0, 40, true),
  ((SELECT id FROM products WHERE slug = 'high-rise-skinny-jeans'), 'HRSJ-BLU-M', (SELECT id FROM colors WHERE slug = 'blue'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 35, false),
  ((SELECT id FROM products WHERE slug = 'high-rise-skinny-jeans'), 'HRSJ-BLK-S', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 's'), 0, 30, false),
  
  -- Tech Fleece Hoodie variants
  ((SELECT id FROM products WHERE slug = 'tech-fleece-hoodie'), 'TFH-BLK-M', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 45, true),
  ((SELECT id FROM products WHERE slug = 'tech-fleece-hoodie'), 'TFH-BLK-L', (SELECT id FROM colors WHERE slug = 'black'), (SELECT id FROM sizes WHERE slug = 'l'), 0, 40, false),
  ((SELECT id FROM products WHERE slug = 'tech-fleece-hoodie'), 'TFH-GRY-M', (SELECT id FROM colors WHERE slug = 'gray'), (SELECT id FROM sizes WHERE slug = 'm'), 0, 35, false);

-- Insert product images
INSERT INTO product_images (product_id, url, alt_text, position, is_primary) VALUES
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800', 'Nike Air Max 90 Essential', 1, true),
  ((SELECT id FROM products WHERE slug = 'ultraboost-22'), 'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=800', 'Adidas Ultraboost 22', 1, true),
  ((SELECT id FROM products WHERE slug = '501-original-fit-jeans'), 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=800', 'Levis 501 Original Fit Jeans', 1, true),
  ((SELECT id FROM products WHERE slug = 'rs-x-reinvention'), 'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800', 'Puma RS-X Reinvention', 1, true),
  ((SELECT id FROM products WHERE slug = 'fresh-foam-1080v12'), 'https://images.unsplash.com/photo-1539185441755-769473a23570?w=800', 'New Balance Fresh Foam 1080v12', 1, true),
  ((SELECT id FROM products WHERE slug = 'oversized-graphic-tee'), 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=800', 'Oversized Graphic Tee', 1, true),
  ((SELECT id FROM products WHERE slug = 'slim-fit-chino-pants'), 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=800', 'Slim Fit Chino Pants', 1, true),
  ((SELECT id FROM products WHERE slug = 'heattech-ultra-warm-jacket'), 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=800', 'HEATTECH Ultra Warm Jacket', 1, true),
  ((SELECT id FROM products WHERE slug = 'classic-leather-sneakers'), 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800', 'Classic Leather Sneakers', 1, true),
  ((SELECT id FROM products WHERE slug = 'ribbed-knit-sweater'), 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=800', 'Ribbed Knit Sweater', 1, true),
  ((SELECT id FROM products WHERE slug = 'high-rise-skinny-jeans'), 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=800', 'High-Rise Skinny Jeans', 1, true),
  ((SELECT id FROM products WHERE slug = 'tech-fleece-hoodie'), 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=800', 'Tech Fleece Hoodie', 1, true);

-- Insert some reviews
INSERT INTO reviews (product_id, user_id, rating, title, content, is_verified) VALUES
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), NULL, 5, 'Best sneakers ever!', 'Super comfortable and stylish. I wear them every day.', true),
  ((SELECT id FROM products WHERE slug = 'air-max-90-essential'), NULL, 4, 'Great quality', 'Exactly as described. Very happy with my purchase.', true),
  ((SELECT id FROM products WHERE slug = 'ultraboost-22'), NULL, 5, 'Perfect for running', 'The cushioning is incredible. Best running shoes I have owned.', true),
  ((SELECT id FROM products WHERE slug = '501-original-fit-jeans'), NULL, 4, 'Classic fit', 'Timeless style that never goes out of fashion.', true),
  ((SELECT id FROM products WHERE slug = 'tech-fleece-hoodie'), NULL, 5, 'So warm and cozy', 'Perfect for cold weather. Love the fit!', true);

-- Update product ratings based on reviews
UPDATE products SET 
  average_rating = (
    SELECT COALESCE(AVG(rating)::numeric(2,1), 0) 
    FROM reviews 
    WHERE reviews.product_id = products.id
  ),
  review_count = (
    SELECT COUNT(*) 
    FROM reviews 
    WHERE reviews.product_id = products.id
  );
