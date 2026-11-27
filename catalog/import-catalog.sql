-- H&M sample: 300 products, 900 demo variants. Prices/sizes/stock are synthetic.
-- Existing records are preserved. Reruns skip imported articles by SKU.
BEGIN;
SET LOCAL standard_conforming_strings = on;
DO $catalog$ DECLARE category_key integer; product_key integer; variant_key integer; BEGIN
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0572260001-S', 'HM-0572260001-M', 'HM-0572260001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Stripe LS Tee', 'Long-sleeved top in soft cotton jersey with ribbing around the neckline and cuffs', 19.99, '/images/catalog/0572260001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0572260001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0572260001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0572260001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0770816001-S', 'HM-0770816001-M', 'HM-0770816001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Robbie Tee 9.99:-', 'T-shirt in soft cotton with contrasting colour panels along the shoulders and sleeves.', 19.99, '/images/catalog/0770816001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0770816001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0770816001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0770816001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0793104011-S', 'HM-0793104011-M', 'HM-0793104011-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'GREY Zero Tee', 'T-shirt in soft slub cotton jersey with a slightly wider neckline, a seam centre back and raw, roll edges around the neckline and sleeves. Slightly longer and rounded at the back.', 19.99, '/images/catalog/0793104011.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Purple', 'HM-0793104011-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Purple', 'HM-0793104011-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Purple', 'HM-0793104011-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0569997001-S', 'HM-0569997001-M', 'HM-0569997001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'R-NECK BASIC FIT FANCY', 'Round-necked T-shirt in soft cotton jersey.', 19.99, '/images/catalog/0569997001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0569997001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0569997001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0569997001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0656668004-S', 'HM-0656668004-M', 'HM-0656668004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TANGO MUSCLE TEE V-NECK', 'V-neck T-shirt in stretch cotton jersey with a double trim around the neckline and sleeves. Muscle fit – a fit designed to showcase the physique. Narrow shoulders and gently tapered sleeves create a flattering silhouette.', 19.99, '/images/catalog/0656668004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Red', 'HM-0656668004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Red', 'HM-0656668004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Red', 'HM-0656668004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0702932019-S', 'HM-0702932019-M', 'HM-0702932019-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'R-neck Allington TVP', 'Round-necked T-shirt in premium cotton jersey.', 19.99, '/images/catalog/0702932019.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Orange', 'HM-0702932019-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Orange', 'HM-0702932019-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Orange', 'HM-0702932019-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0591466012-S', 'HM-0591466012-M', 'HM-0591466012-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PRINCE ERIC BASIC PROGRAM', 'T-shirt in slub cotton jersey with sewn-in turn-ups at the sleeves. Rounded and slightly longer at the back.', 19.99, '/images/catalog/0591466012.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Green', 'HM-0591466012-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Green', 'HM-0591466012-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Green', 'HM-0591466012-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0757805004-S', 'HM-0757805004-M', 'HM-0757805004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Wow Rocky Tee 4.99:-', 'T-shirt in soft cotton jersey with sewn-in turn-ups on the sleeves.', 19.99, '/images/catalog/0757805004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Pink', 'HM-0757805004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Pink', 'HM-0757805004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Pink', 'HM-0757805004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0797862002-S', 'HM-0797862002-M', 'HM-0797862002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'NASA SS Tee 14.99:-', 'T-shirt in printed cotton jersey with ribbing around the neckline.', 19.99, '/images/catalog/0797862002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0797862002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0797862002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0797862002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0567418054-S', 'HM-0567418054-M', 'HM-0567418054-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'MAXENCE TEE', 'Round-necked T-shirt in sturdy cotton piqué.', 19.99, '/images/catalog/0567418054.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0567418054-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0567418054-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0567418054-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0596270001-S', 'HM-0596270001-M', 'HM-0596270001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mike printed stripe', 'T-shirt in cotton jersey with a stripe print.', 19.99, '/images/catalog/0596270001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0596270001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0596270001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0596270001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0567413024-S', 'HM-0567413024-M', 'HM-0567413024-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'FORTUNA', 'T-shirt in cotton jersey.', 19.99, '/images/catalog/0567413024.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0567413024-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0567413024-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0567413024-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0763275008-S', 'HM-0763275008-M', 'HM-0763275008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'RYAN V-NECK', 'V-neck T-shirt in soft cotton jersey.', 19.99, '/images/catalog/0763275008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0763275008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0763275008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0763275008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0609146002-S', 'HM-0609146002-M', 'HM-0609146002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'LARRY LS HENLEY', 'Henley shirt in cotton jersey with a button placket and long sleeves with a tab and button.', 19.99, '/images/catalog/0609146002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0609146002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0609146002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0609146002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0671777014-S', 'HM-0671777014-M', 'HM-0671777014-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Roll Up Tee', 'T-shirt in printed jersey with a chest pocket and short sleeves with sewn-in turn-ups.', 19.99, '/images/catalog/0671777014.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0671777014-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0671777014-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0671777014-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0781758008-S', 'HM-0781758008-M', 'HM-0781758008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'FRAME Easy Care TVP', 'Shirt in woven fabric with an easy-iron finish. Turn-down collar, classic front and darts and a yoke at the back. Long sleeves, narrow cuffs with adjustable buttoning, and a rounded hem. Slim Fit – a fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0781758008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0781758008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0781758008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0781758008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0501616008-S', 'HM-0501616008-M', 'HM-0501616008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'FRAME Easy Iron', 'Long-sleeved shirt in a cotton blend with an easy-iron finish. Turn-down collar, classic front, narrow cuffs with adjustable buttoning, darts at the back and a rounded hem. Slim fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0501616008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0501616008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0501616008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0501616008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0584298010-S', 'HM-0584298010-M', 'HM-0584298010-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'OLIVER OXFORD SHIRT', 'Shirt in organic Oxford cotton with a button-down collar, classic front, open chest pocket and yoke with a hanger at the back. Long sleeves with adjustable buttoning at the cuffs, and a rounded hem. Regular Fit – a classic fit with good room for movement and a gently tapered waist to create a comfortable, tailored silhouette.', 34.99, '/images/catalog/0584298010.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0584298010-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0584298010-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0584298010-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0555487002-S', 'HM-0555487002-M', 'HM-0555487002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mandarine Lang!', 'Shirt in premium cotton with a grandad collar, classic front and chest pocket. Long sleeves with buttoned cuffs, and a rounded hem. Slim fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0555487002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0555487002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0555487002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0555487002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0624730003-S', 'HM-0624730003-M', 'HM-0624730003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TD Broady', 'Shirt in a striped premium cotton weave with a turn-down collar, French front, long sleeves with adjustable buttoning at the cuffs, and a rounded hem. Slim fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0624730003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Pink', 'HM-0624730003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Pink', 'HM-0624730003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Pink', 'HM-0624730003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0551989026-S', 'HM-0551989026-M', 'HM-0551989026-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'FRAME Easy Iron fancy', 'Long-sleeved shirt in a cotton blend with an easy-iron finish, turn-down collar and classic front. Narrow cuffs with adjustable buttoning, a yoke and darts at the back and a rounded hem. Slim fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0551989026.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0551989026-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0551989026-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0551989026-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0539217008-S', 'HM-0539217008-M', 'HM-0539217008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'DUSTY French placket- linen', 'Straight-style shirt in linen with a turn-down collar, French front and yoke at the back. Open chest pocket, long sleeves with adjustable buttoning at the cuffs, and a rounded hem.', 34.99, '/images/catalog/0539217008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Pink', 'HM-0539217008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Pink', 'HM-0539217008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Pink', 'HM-0539217008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0706274007-S', 'HM-0706274007-M', 'HM-0706274007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sam ls herringbone stripe', 'Shirt in a cotton herringbone weave with a button-down collar, classic front, open chest pocket and yoke with a pleat at the back. Long sleeves with adjustable buttoning at the cuffs, and a rounded hem. Regular fit – a classic fit with good room for movement and a gently shaped waist to create a comfortable, tailored silhouette.', 34.99, '/images/catalog/0706274007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Green', 'HM-0706274007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Green', 'HM-0706274007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Green', 'HM-0706274007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0825624003-S', 'HM-0825624003-M', 'HM-0825624003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PAPER SHACKET(1)', 'Shirt jacket in airy cotton poplin with a collar, concealed zip down the front and a yoke at the back. Flap chest pockets with a pleat and concealed press-studs, welt side pockets and long sleeves with buttoned cuffs. Unlined.', 34.99, '/images/catalog/0825624003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0825624003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0825624003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0825624003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0395127040-S', 'HM-0395127040-M', 'HM-0395127040-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'CA Gustavsberg', 'Shirt in premium cotton with a cutaway collar, French front and yoke at the back. Long sleeves with adjustable buttoning at the cuffs, and a rounded hem. Varying pattern on the inside of the cuffs and collar stand. Slim Fit – a fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0395127040.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0395127040-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0395127040-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0395127040-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0559956011-S', 'HM-0559956011-M', 'HM-0559956011-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sam ls', 'Shirt in an Oxford cotton weave with a narrow button-down collar, classic front, open chest pocket and yoke with a pleat at the back. Long sleeves with adjustable buttoning at the cuffs, and a rounded hem. Regular fit – a classic fit with good room for movement and a gently shaped waist to create a comfortable, tailored silhouette.', 34.99, '/images/catalog/0559956011.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0559956011-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0559956011-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0559956011-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0512385008-S', 'HM-0512385008-M', 'HM-0512385008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Drape LS shirt', 'Straight-cut shirt in a viscose weave with a gently tapered waist, narrow turn-down collar and classic front. Long sleeves with adjustable buttoning at the cuffs and a rounded hem. Slightly longer at the back.', 34.99, '/images/catalog/0512385008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0512385008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0512385008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0512385008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0666392015-S', 'HM-0666392015-M', 'HM-0666392015-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lucas linen shirt', 'Shirt in a linen and cotton weave with a concealed button-down collar, classic front and open chest pocket. Long sleeves with adjustable buttoning at the cuffs, a yoke with a pleat at the back, and a rounded hem. Slim fit – a modern fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0666392015.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0666392015-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0666392015-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0666392015-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0731396001-S', 'HM-0731396001-M', 'HM-0731396001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lenny ss aop', 'Short-sleeved shirt in a patterned cotton weave with a turn-down collar, classic front and rounded hem. Slightly longer at the back. Regular Fit – a classic fit with good room for movement and a gently shaped waist to create a comfortable, tailored silhouette.', 34.99, '/images/catalog/0731396001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0731396001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0731396001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0731396001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0739217001-S', 'HM-0739217001-M', 'HM-0739217001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TD AOP photoflower', 'Shirt in an airy, patterned viscose and cotton weave with a turn-down collar and French front. Long sleeves with adjustable buttoning at the cuffs, a yoke at the back, and a rounded hem. Slim Fit – a fit with narrow shoulders and a tapered waist for a fitted silhouette.', 34.99, '/images/catalog/0739217001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0739217001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0739217001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0739217001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0640755001-S', 'HM-0640755001-M', 'HM-0640755001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Allen Sweater', 'Top in sweatshirt fabric made from a cotton blend with a stand-up collar with a zip at the front and a kangaroo pocket. Dropped shoulders, long sleeves and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0640755001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0640755001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0640755001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0640755001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0693986002-S', 'HM-0693986002-M', 'HM-0693986002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'V-neck Argyle', 'Long-sleeved jumper knitted in a soft wool blend with a V-neck, a jacquard-knit front and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0693986002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0693986002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0693986002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0693986002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0773977003-S', 'HM-0773977003-M', 'HM-0773977003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Calum cableknit r-neck', 'Jumper in a soft cable knit with a fine-knit back. Round, ribbed neckline, long sleeves and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0773977003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellowish Brown', 'HM-0773977003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellowish Brown', 'HM-0773977003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellowish Brown', 'HM-0773977003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0727808006-S', 'HM-0727808006-M', 'HM-0727808006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'R-Neck Pisa TVP', 'Jumper in soft, fine-knit merino wool with a round neck, long sleeves and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0727808006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0727808006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0727808006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0727808006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0685813032-S', 'HM-0685813032-M', 'HM-0685813032-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PETAR SWEATSHIRT', 'Top in soft sweatshirt fabric. Slightly looser fit with dropped shoulders and ribbing around the neckline, cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0685813032.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Yellow', 'HM-0685813032-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Yellow', 'HM-0685813032-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Yellow', 'HM-0685813032-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0742258010-S', 'HM-0742258010-M', 'HM-0742258010-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TRUXTON HOOD', 'Top in sweatshirt fabric with a jersey-lined, drawstring hood with a wrapover front. Dropped shoulders, long sleeves, pockets in the side seams and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0742258010.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0742258010-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0742258010-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0742258010-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0461327008-S', 'HM-0461327008-M', 'HM-0461327008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Rollerneck Charlie TVP', 'Polo-neck jumper in fine-knit premium cotton with ribbing at the cuffs and hem.', 39.99, '/images/catalog/0461327008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0461327008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0461327008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0461327008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0755780003-S', 'HM-0755780003-M', 'HM-0755780003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Arron r-neck stripe', 'Long-sleeved jumper in fine-knit cotton with ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0755780003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0755780003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0755780003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0755780003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0640291005-S', 'HM-0640291005-M', 'HM-0640291005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Harvey hood', 'Jumper knitted in soft cotton with a lined drawstring hood, button placket, kangaroo pocket and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0640291005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0640291005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0640291005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0640291005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0802107001-S', 'HM-0802107001-M', 'HM-0802107001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'LARRY AOP', 'Top in soft, patterned cotton jersey with a round neckline, buttons down the front and long sleeves with a tab and button.', 39.99, '/images/catalog/0802107001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0802107001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0802107001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0802107001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0572325006-S', 'HM-0572325006-M', 'HM-0572325006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Panelled Sweater', 'Block-coloured top in sweatshirt fabric with long raglan sleeves and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0572325006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0572325006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0572325006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0572325006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0634231001-S', 'HM-0634231001-M', 'HM-0634231001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PILE HOOD', 'Top in soft pile with a drawstring hood with a wrapover front, and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0634231001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0634231001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0634231001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0634231001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0782479001-S', 'HM-0782479001-M', 'HM-0782479001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'AXIS MUSCLE FIT SWEATER', 'Jumper in soft, rib-knit cotton with a round neckline, long raglan sleeves and ribbing around the cuffs and hem. Muscle Fit – a fit designed to showcase the body’s physique with narrow shoulders and tapered sleeves to create a flattering silhouette.', 39.99, '/images/catalog/0782479001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0782479001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0782479001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0782479001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0730857007-S', 'HM-0730857007-M', 'HM-0730857007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PEBBLE knitted crewneck 1', 'Long-sleeved jumper in soft, fine-knit cashmere with ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0730857007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0730857007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0730857007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0730857007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0800396004-S', 'HM-0800396004-M', 'HM-0800396004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'IRISH CAFE RACER JACKET', 'Cardigan in quilted jersey with a zip down the front, small stand-up collar with a press-stud, welt front pockets and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0800396004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0800396004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0800396004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0800396004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0917297005-S', 'HM-0917297005-M', 'HM-0917297005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'BLANKS JERRY OVERSIZED HOOD', 'Blank Staples is a streetwear collection of minimalistic pieces that are the perfect canvas for your personal style and creativity. This cosy hoodie is made from heavy, 460 gsm cotton sweatshirt fabric for a premium handfeel. In a straight cut and oversized for a relaxed fit, it has a double-layered, drawstring hood, kangaroo pocket, low dropped shoulders, long sleeves and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0917297005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellowish Brown', 'HM-0917297005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellowish Brown', 'HM-0917297005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellowish Brown', 'HM-0917297005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0581979005-S', 'HM-0581979005-M', 'HM-0581979005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Chester OH Hoodie', 'Top in sweatshirt fabric with a print motif and lined drawstring hood. Long raglan sleeves, kangaroo pocket and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0581979005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0581979005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0581979005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0581979005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0827141004-S', 'HM-0827141004-M', 'HM-0827141004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Terry Hood', 'Hoodie in lightweight cotton sweatshirt fabric with a kangaroo pocket and double-layered, drawstring hood with a wrapover front. Ribbing at the cuffs and hem.', 39.99, '/images/catalog/0827141004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0827141004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0827141004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0827141004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0717995003-S', 'HM-0717995003-M', 'HM-0717995003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ROLAND SET IN', 'Top in lightweight sweatshirt fabric with long sleeves, a kangaroo pocket and a jersey-lined, drawstring hood with a wrapover front. Ribbing at the cuffs and hem.', 39.99, '/images/catalog/0717995003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0717995003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0717995003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0717995003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0176209039-S', 'HM-0176209039-M', 'HM-0176209039-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mr Harrington w/hood', 'Short, padded jacket with a jersey-lined hood and stand-up collar with a drawstring. Zip down the front, flap side pockets with a press-stud, one inner pocket, and ribbing at the cuffs and hem. Quilted lining.', 39.99, '/images/catalog/0176209039.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0176209039-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0176209039-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0176209039-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0738713012-S', 'HM-0738713012-M', 'HM-0738713012-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Printed Hood 24.99 B2', 'Long-sleeved hoodie in sweatshirt fabric with a jersey-lined, drawstring hood, kangaroo pocket and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0738713012.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Green', 'HM-0738713012-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Green', 'HM-0738713012-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Green', 'HM-0738713012-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0679525008-S', 'HM-0679525008-M', 'HM-0679525008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Aston color block hood', 'Top in block-coloured sweatshirt fabric with a lined drawstring hood with a wrapover front. Kangaroo pocket and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0679525008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellow', 'HM-0679525008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellow', 'HM-0679525008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellow', 'HM-0679525008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0805455001-S', 'HM-0805455001-M', 'HM-0805455001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ROBIN SLIM FIT HOOD', 'Jacket in lightweight sweatshirt fabric with a jersey-lined, drawstring hood and zip down the front. Welt side pockets, stretch ribbed panels at the sides and ribbing at the cuffs and hem. Slim Fit.', 39.99, '/images/catalog/0805455001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0805455001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0805455001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0805455001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0685814033-S', 'HM-0685814033-M', 'HM-0685814033-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'RICHIE HOOD', 'Hoodie in sweatshirt fabric made from a cotton blend. Relaxed fit with a lined, drawstring hood, long sleeves, kangaroo pocket and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0685814033.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Pink', 'HM-0685814033-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Pink', 'HM-0685814033-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Pink', 'HM-0685814033-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0477163001-S', 'HM-0477163001-M', 'HM-0477163001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Shaun (1)', 'Windbreaker in woven fabric with a mesh-lined, drawstring hood, zip down the front, jetted side pockets and an inner pocket. Sturdy ribbing at the cuffs and hem. Mesh lining.', 39.99, '/images/catalog/0477163001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0477163001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0477163001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0477163001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0547482003-S', 'HM-0547482003-M', 'HM-0547482003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Cousin Hood', 'Top in sweatshirt fabric with a lined drawstring hood, embroidered motif on the front and kangaroo pocket. Gently dropped shoulders, long sleeves, and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0547482003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0547482003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0547482003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0547482003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0574148002-S', 'HM-0574148002-M', 'HM-0574148002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Chapman Hood', 'Top in printed sweatshirt fabric with a lined drawstring hood, kangaroo pocket and ribbed sections at the sides. Gently dropped shoulders, long sleeves, and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0574148002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Green', 'HM-0574148002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Green', 'HM-0574148002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Green', 'HM-0574148002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0782880014-S', 'HM-0782880014-M', 'HM-0782880014-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Nasa Hood 29.99:-', 'Top in soft, printed sweatshirt fabric with long sleeves, a double-layered drawstring hood with a wrapover front, a kangaroo pocket and ribbing at the cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0782880014.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0782880014-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0782880014-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0782880014-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0762169005-S', 'HM-0762169005-M', 'HM-0762169005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Alaska jacket', 'Slightly longer jacket in woven fabric with a lined, drawstring hood, zip and wind flap with press-studs down the front and a concealed drawstring at the waist. Flap chest and front pockets with concealed press-studs, an inner pocket with a hook and loop fastening, and an adjustable tab with a press-stud at the cuffs. Lined.', 39.99, '/images/catalog/0762169005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0762169005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0762169005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0762169005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0521062007-S', 'HM-0521062007-M', 'HM-0521062007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Hoodie') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Hoodie';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Printed Hood 29.99', 'Top in patterned sweatshirt fabric with a text motif in a relaxed fit with dropped shoulders, long sleeves, a lined, drawstring hood, kangaroo pocket and ribbing at the cuffs and hem.', 39.99, '/images/catalog/0521062007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0521062007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0521062007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0521062007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0793368001-S', 'HM-0793368001-M', 'HM-0793368001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Slim Straight Selvedge', '5-pocket, slim-fit jeans in washed denim with a regular waist, zip fly and gently tapered legs. The jeans are made from selvedge denim – a high-quality denim woven on traditional shuttle looms with a distinctive red/white selvedge that stops the fabric from unravelling. The cotton content of the jeans is partly recycled.', 44.99, '/images/catalog/0793368001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0793368001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0793368001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0793368001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0636207015-S', 'HM-0636207015-M', 'HM-0636207015-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Slim 5pkt Lowprice', '5-pocket jeans in washed denim with a regular waist, zip fly and slim legs.', 44.99, '/images/catalog/0636207015.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0636207015-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0636207015-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0636207015-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0766041001-S', 'HM-0766041001-M', 'HM-0766041001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Godfather slim PQ chino', 'Chinos in premium cotton twill with an extended waistband and concealed hook-and-eye fastening. Zip fly, side pockets and welt back pockets with a button. Slim Fit – a fit that is close-fitting at the thighs, knees and ankles to create a fitted silhouette.', 44.99, '/images/catalog/0766041001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0766041001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0766041001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0766041001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0449897015-S', 'HM-0449897015-M', 'HM-0449897015-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Slim 5pkt', '5-pocket jeans in washed stretch denim with a regular waist, button fly and slim legs.', 44.99, '/images/catalog/0449897015.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0449897015-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0449897015-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0449897015-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0662553003-S', 'HM-0662553003-M', 'HM-0662553003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Straight Mezzo 1', '5-pocket denim jeans with a regular waist, button fly and straight legs.', 44.99, '/images/catalog/0662553003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0662553003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0662553003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0662553003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0543133003-S', 'HM-0543133003-M', 'HM-0543133003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'VINCENT SWEATPANTS', 'Sweatpants in a regular fit with an elasticated drawstring waist, slightly lower crotch, welt side pockets and a welt back pocket. Tapered legs with ribbed hems. Soft brushed inside.', 44.99, '/images/catalog/0543133003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0543133003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0543133003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0543133003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0831193002-S', 'HM-0831193002-M', 'HM-0831193002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Santana cargo new PID', 'Trousers in sturdy cotton twill with a zip fly and button, side pockets, welt back pockets with a button and flap leg pockets with a button. Slim Fit – a fit that is close-fitting at the thighs, knees and ankles to create a fitted silhouette.', 44.99, '/images/catalog/0831193002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0831193002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0831193002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0831193002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0778869001-S', 'HM-0778869001-M', 'HM-0778869001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mike Cord jogger', 'Joggers in soft cotton corduroy in a relaxed fit with an elasticated drawstring waist, fake fly and slightly lower crotch. Side pockets, welt back pockets and tapered legs with elasticated hems.', 44.99, '/images/catalog/0778869001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0778869001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0778869001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0778869001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0451229044-S', 'HM-0451229044-M', 'HM-0451229044-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Skinny 5pkt Malcolm', '5-pocket low-rise jeans in washed stretch denim with a button fly and skinny legs.', 44.99, '/images/catalog/0451229044.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0451229044-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0451229044-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0451229044-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0779341002-S', 'HM-0779341002-M', 'HM-0779341002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pop eye chino', 'Chinos in a cotton weave with a regular, elasticated drawstring waist, fake fly, side pockets, welt back pockets and tapered legs.', 44.99, '/images/catalog/0779341002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0779341002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0779341002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0779341002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0685815001-S', 'HM-0685815001-M', 'HM-0685815001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jerry Jogger', 'Joggers in sweatshirt fabric with an elasticated drawstring waist, side pockets, a back pocket and ribbed hems. Soft brushed inside.', 44.99, '/images/catalog/0685815001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0685815001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0685815001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0685815001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0815456009-S', 'HM-0815456009-M', 'HM-0815456009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Madison Slim Stretch Chino', 'Chinos in extra-stretchy cotton twill with a zip fly, side pockets, a coin pocket and welt back pockets with a button. Slim Fit – a fit that is close-fitting at the thighs, knees and ankles to create a fitted silhouette.', 44.99, '/images/catalog/0815456009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0815456009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0815456009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0815456009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0504416001-S', 'HM-0504416001-M', 'HM-0504416001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Spartan TRS', 'Suit trousers in a textured stretch weave with an extended waistband, concealed hook-and-eye fastener and zip fly. Side pockets, welt back pockets with a flap and legs with creases. Slim fit that is close-fitting at the thighs, knees and ankles to create a fitted silhouette. For matching jacket, search on 0504415.', 44.99, '/images/catalog/0504416001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0504416001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0504416001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0504416001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0784245009-S', 'HM-0784245009-M', 'HM-0784245009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Michael Joggers 24.99:-', 'Joggers in sweatshirt fabric with contrasting colour stripes down the sides, an elasticated drawstring waist and slightly lower crotch. Side pockets, one back pocket and tapered legs with ribbed hems. Soft brushed inside.', 44.99, '/images/catalog/0784245009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0784245009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0784245009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0784245009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0558740001-S', 'HM-0558740001-M', 'HM-0558740001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jimmy Jogger', 'Trousers in sweatshirt fabric with an elasticated drawstring waist, slightly lower crotch, gently tapered legs, side pockets and ribbed hems. Soft brushed inside.', 44.99, '/images/catalog/0558740001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0558740001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0558740001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0558740001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0740459002-S', 'HM-0740459002-M', 'HM-0740459002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'CSP Down jacket', 'Quilted, lightweight jacket in woven fabric with a ribbed stand-up collar, zip down the front, side pockets and ribbing at the cuffs. Filling 80% down and 20% feathers. Supplied with a practical storage bag with an elasticated drawstring. Size of bag 11.5x24 cm.', 69.99, '/images/catalog/0740459002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Green', 'HM-0740459002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Green', 'HM-0740459002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Green', 'HM-0740459002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0497637001-S', 'HM-0497637001-M', 'HM-0497637001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Bobby (1)', 'Nylon jacket with a zip down the front, flap front pockets with a press-stud, a zipped sleeve pocket and one inner pocket. Ribbing around the neckline, cuffs and hem. Fine-knit lining.', 69.99, '/images/catalog/0497637001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0497637001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0497637001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0497637001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0694111006-S', 'HM-0694111006-M', 'HM-0694111006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dos jacket', 'Jacket in a woven cotton blend with a stand-up collar with a decorative zip, and zip with a wind flap and press-studs down the front. Flap chest and patch pockets with a button, a concealed drawstring at the waist and a button at the cuffs. Lined.', 69.99, '/images/catalog/0694111006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0694111006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0694111006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0694111006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0694061001-S', 'HM-0694061001-M', 'HM-0694061001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Andreas', 'Bomber jacket woven in a nylon blend with a stand-up collar that has a decorative zip and tab with press-studs. Zip down the front, a chest pocket, zipped side pockets and one inner pocket with a concealed press-stud. Ribbing at the cuffs and hem. Lined.', 69.99, '/images/catalog/0694061001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0694061001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0694061001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0694061001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0497640002-S', 'HM-0497640002-M', 'HM-0497640002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'D. Kurt Denim (1)', 'Jacket in washed denim with a collar and buttons down the front. Flap chest pockets with a button, side pockets, buttoned cuffs and an adjustable tab and buttons at the sides.', 69.99, '/images/catalog/0497640002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0497640002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0497640002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0497640002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0602673008-S', 'HM-0602673008-M', 'HM-0602673008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'BIGGIE bomber', 'Bomber jacket in woven fabric with a ribbed stand-up collar and zip down the front. Zipped chest pocket, pockets in the side seams, an inner pocket with a press-stud, and ribbing at the cuffs and hem. Lined.', 69.99, '/images/catalog/0602673008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0602673008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0602673008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0602673008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0560621002-S', 'HM-0560621002-M', 'HM-0560621002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pat Pile Trucker', 'Jacket in washed denim with a pile collar and press-studs down the front. Welt side pockets, a flap chest pocket with a press-stud, adjustable tabs with press-studs at the sides and press-studs at the cuffs. Pile lining.', 69.99, '/images/catalog/0560621002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0560621002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0560621002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0560621002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0634744005-S', 'HM-0634744005-M', 'HM-0634744005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Max racer jacket', 'Jacket in imitation leather with quilted sections and a small stand-up collar with a tab and press-stud. Zip down the front, zipped side pockets and an inner pocket. Lined.', 69.99, '/images/catalog/0634744005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0634744005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0634744005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0634744005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0459428004-S', 'HM-0459428004-M', 'HM-0459428004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jerry Hood', 'Long T-shirt in jersey with a washed look, with a drawstring hood, short sleeves with sewn-in turn-ups, and a rounded, raw-edge hem.', 69.99, '/images/catalog/0459428004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0459428004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0459428004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0459428004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0754387008-S', 'HM-0754387008-M', 'HM-0754387008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Kurt Cord Jacket', 'Short jacket in corduroy with metal buttons. Collar, buttons down the front, flap chest pockets with a button, side pockets, buttoned cuffs and an adjustable tab and button at the sides. Unlined.', 69.99, '/images/catalog/0754387008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0754387008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0754387008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0754387008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0599796001-S', 'HM-0599796001-M', 'HM-0599796001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Rejje', 'Bomber jacket in woven fabric with appliqués. Ribbed stand-up collar, zip down the front and gathered sleeves with concealed elastication in the seams. Flap side pockets with concealed press-studs, a zipped sleeve pocket, one inner pocket and ribbing at the cuffs and hem. Lined.', 69.99, '/images/catalog/0599796001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0599796001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0599796001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0599796001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0686580001-S', 'HM-0686580001-M', 'HM-0686580001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pollak biker jacket', 'Biker jacket in soft imitation leather with quilted details, notch lapels with press-studs and a diagonal zip down the front. Zipped chest pocket and side pockets, a small flap pocket with a press-stud at the front, an inner pocket with a concealed press-stud, and a zip at the cuffs. Lined.', 69.99, '/images/catalog/0686580001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0686580001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0686580001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0686580001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0768509002-S', 'HM-0768509002-M', 'HM-0768509002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Peter peacoat', 'Double-breasted pea coat in a felted wool blend containing some cashmere. Detachable pile collar, peak lapels and buttons down the front. Welt side pockets, two inner pockets, one with a button, and sleeves with an adjustable tab and button at the cuffs. Lined.', 69.99, '/images/catalog/0768509002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0768509002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0768509002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0768509002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0512725001-S', 'HM-0512725001-M', 'HM-0512725001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lars', 'Padded parka in woven fabric with a fleece-lined drawstring hood and zip with a wind flap and press-studs down the front. Flap chest and front pockets with a press-stud, a drawstring at the waist and an adjustable hook and loop tab at the cuffs. Lined.', 69.99, '/images/catalog/0512725001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0512725001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0512725001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0512725001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0599945008-S', 'HM-0599945008-M', 'HM-0599945008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Simz anorak(1)', 'Popover jacket in woven fabric with a drawstring hood and zip at the top. Large front pocket with a concealed zip, and elastication at the cuffs. Mesh lining.', 69.99, '/images/catalog/0599945008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0599945008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0599945008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0599945008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0910866001-S', 'HM-0910866001-M', 'HM-0910866001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TECH Miro Carcoat', 'Car coat in water-repellent functional fabric with a collar, mesh-lined, loose yoke at the back and taped zip and wind flap with press-studs down the front. Long sleeves with a tab and fastener at the cuffs, ventilation holes with eyelets under the sleeves and a reflective print on one sleeve. Single back vent. Lining with taped seams.', 89.99, '/images/catalog/0910866001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0910866001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0910866001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0910866001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0788301002-S', 'HM-0788301002-M', 'HM-0788301002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'slytherin single breasted', 'Stylish coat woven in a wool blend with narrow notch lapels and a decorative buttonhole. Fastening with three buttons at the front, a chest pocket, diagonal welt pockets at the sides and two inner pockets, one at each side. Decorative buttons at the cuffs and a single back vent. Lined. The wool content of the coat and the polyester content of the lining are recycled.', 89.99, '/images/catalog/0788301002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0788301002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0788301002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0788301002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0765907002-S', 'HM-0765907002-M', 'HM-0765907002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Alfie paletot', 'Single-breasted coat in a wool blend with notch lapels, a chest pocket, flap front pockets and two inner pockets. Decorative buttons at the cuffs and a single back vent. Lined.', 89.99, '/images/catalog/0765907002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0765907002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0765907002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0765907002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0788281003-S', 'HM-0788281003-M', 'HM-0788281003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sweep chimney coat', 'Coat in sturdy twill made from a viscose blend. Stand-up collar with concealed press-studs and a concealed zip down the front, welt side pockets, two inner pockets, and a zip at the cuffs. Lined.', 89.99, '/images/catalog/0788281003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0788281003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0788281003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0788281003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0566542002-S', 'HM-0566542002-M', 'HM-0566542002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dennis Carcoat', 'Car coat in woven fabric with a slight sheen. Wide collar, buttons down the front, welt side pockets, two inner pockets and a single back vent. Lined.', 89.99, '/images/catalog/0566542002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0566542002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0566542002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0566542002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0635495002-S', 'HM-0635495002-M', 'HM-0635495002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'slytherin single breasted', 'Coat in a felted wool blend with narrow notch lapels, a decorative buttonhole and buttons down the front. Chest pocket, welt side pockets, two inner pockets, decorative buttons at the cuffs and a single back vent. Lined.', 89.99, '/images/catalog/0635495002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0635495002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0635495002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0635495002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0758626004-S', 'HM-0758626004-M', 'HM-0758626004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'browser trench', 'Single-breasted trenchcoat in woven fabric with a collar, shoulder tabs with a button, and a concealed hook-and-eye fastening and buttons at the front. Loose yoke at the back, partial yoke at the front, side pockets and an inner pocket. Tab and metal fastener at the cuffs and a single back vent.', 89.99, '/images/catalog/0758626004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0758626004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0758626004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0758626004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0811551001-S', 'HM-0811551001-M', 'HM-0811551001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'TJ Chimney Coat Grey CN', 'Coat in twill made from a wool blend. High collar with concealed press-studs, buttons down the front and at the cuffs, front pockets, two inner pockets and a single back vent. Lined. The wool content of the coat is recycled.', 89.99, '/images/catalog/0811551001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0811551001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0811551001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0811551001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0666541002-S', 'HM-0666541002-M', 'HM-0666541002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Uranus Parka', 'Padded parka in woven fabric with a zip and wind flap with concealed press-studs down the front, and a hood with an adjustable tab and metal fastener at the back. Zipped handwarmer pockets, flap front pockets with concealed press-studs, inner ribbing at the cuffs and an elasticated drawstring at the back of the hem. Longer at the back. Lined.', 89.99, '/images/catalog/0666541002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0666541002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0666541002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0666541002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0694817001-S', 'HM-0694817001-M', 'HM-0694817001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'energy herrington jacket', 'Jacket woven in a cotton blend with a zip down the front and stand-up collar with buttons. Loose yoke at the back, open side pockets, an inner pocket with a button, and wide elastication at the cuffs and hem. Lined.', 89.99, '/images/catalog/0694817001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0694817001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0694817001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0694817001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0863429004-S', 'HM-0863429004-M', 'HM-0863429004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Slytherin', 'Single-breasted coat in recycled wool and recycled polyester with notch lapels. Chest pocket, diagonal welt side pockets and two inner pockets. Decorative buttons at the cuffs, and a single back vent. Recycled polyester lining.', 89.99, '/images/catalog/0863429004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0863429004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0863429004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0863429004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0880485004-S', 'HM-0880485004-M', 'HM-0880485004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ALFIE COAT', 'Coat in a soft, felted wool blend containing some cashmere. Notch lapels with a decorative buttonhole and buttons down the front. One chest pocket, flap front pockets, two inner pockets, and a single back vent. Twill lining made from recycled polyester. The wool content of the coat is recycled.', 89.99, '/images/catalog/0880485004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0880485004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0880485004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0880485004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0635517001-S', 'HM-0635517001-M', 'HM-0635517001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Horse double breasted', 'Double-breasted, straight-style coat in a felted wool blend with peak lapels, flap front pockets, two inner pockets and a single back vent. Lined. The coat is made partly from recycled wool.', 89.99, '/images/catalog/0635517001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0635517001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0635517001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0635517001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0902841002-S', 'HM-0902841002-M', 'HM-0902841002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Miro carcoat', 'Car coat in woven fabric with a water-repellent finish. Collar, press-studs down the front and diagonal welt front pockets. Ventilating holes with eyelets under the arms, long sleeves with an adjustable tab at the cuffs, and a single back vent. Unlined with taped seams inside. The coat has a water-repellent coating without fluorocarbons.', 89.99, '/images/catalog/0902841002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0902841002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0902841002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0902841002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0501405001-S', 'HM-0501405001-M', 'HM-0501405001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Hanker peacoat', 'Double-breasted pea coat in sturdy twill with welt side pockets, an inner pocket, a tab with a button at the cuffs and a single back vent. Lined.', 89.99, '/images/catalog/0501405001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0501405001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0501405001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0501405001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0617249019-S', 'HM-0617249019-M', 'HM-0617249019-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Reggie (1)', 'Chino shorts in a washed cotton weave with a zip fly, side pockets, a coin pocket and welt back pockets. Regular fit.', 24.99, '/images/catalog/0617249019.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Pink', 'HM-0617249019-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Pink', 'HM-0617249019-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Pink', 'HM-0617249019-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0471714008-S', 'HM-0471714008-M', 'HM-0471714008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Roy Shorts', 'Knee-length shorts in a cotton weave with a button fly, side pockets and a welt back pocket with a button.', 24.99, '/images/catalog/0471714008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0471714008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0471714008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0471714008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0711529001-S', 'HM-0711529001-M', 'HM-0711529001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Johnny Cargo', 'Knee-length cargo shorts in cotton twill with an elasticated waist, zip fly, side pockets, and flap leg and back pockets with a concealed hook and loop fastening.', 24.99, '/images/catalog/0711529001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0711529001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0711529001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0711529001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0275362021-S', 'HM-0275362021-M', 'HM-0275362021-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jersey harem shorts', 'Knee-length shorts in sweatshirt fabric with a low crotch, elasticated drawstring waist, side pockets, back pockets and ribbed hems.', 24.99, '/images/catalog/0275362021.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0275362021-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0275362021-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0275362021-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0772711003-S', 'HM-0772711003-M', 'HM-0772711003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jeff Linen Pullon', 'Shorts in a linen and cotton weave with an elasticated, drawstring waist, fake fly, side pockets and welt back pockets.', 24.99, '/images/catalog/0772711003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0772711003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0772711003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0772711003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0878987001-S', 'HM-0878987001-M', 'HM-0878987001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'WAVE REL LINEN SHORTS', 'Shorts in woven fabric. Relaxed fit with an elasticated, drawstring waist, zip fly and concealed hook-and-eye fastening. Side pockets and a welt back pocket.', 24.99, '/images/catalog/0878987001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0878987001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0878987001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0878987001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0672831001-S', 'HM-0672831001-M', 'HM-0672831001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'RC Jefferson Slim shorts', 'Chino shorts in a cotton weave with a concealed hook-and-eye fastener, zip fly, side pockets and welt back pockets. Slim fit that is close-fitting at the thighs to create a fitted silhouette.', 24.99, '/images/catalog/0672831001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0672831001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0672831001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0672831001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0878941004-S', 'HM-0878941004-M', 'HM-0878941004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'NASA Taped Shorts 19.99:-', 'Knee-length shorts in lightweight sweatshirt fabric with an elasticated, drawstring waist, side pockets and stripes down the sides of the legs.', 24.99, '/images/catalog/0878941004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0878941004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0878941004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0878941004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0584157003-S', 'HM-0584157003-M', 'HM-0584157003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Shorts Slim Cash (1)', '5-pocket shorts in stretch denim with a regular waist, button fly and sewn-in turn-ups at the hem. Slim fit.', 24.99, '/images/catalog/0584157003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0584157003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0584157003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0584157003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0366859031-S', 'HM-0366859031-M', 'HM-0366859031-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Reggie chino shorts', 'Chino shorts in washed cotton twill with a zip fly, side pockets, a coin pocket and welt back pockets. Regular fit.', 24.99, '/images/catalog/0366859031.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0366859031-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0366859031-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0366859031-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0755473003-S', 'HM-0755473003-M', 'HM-0755473003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Shorts Straight Jogger', '5-pocket shorts in soft, stretch denim with a concealed drawstring at the waist, zip fly and button and straight legs.', 24.99, '/images/catalog/0755473003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0755473003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0755473003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0755473003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0687635008-S', 'HM-0687635008-M', 'HM-0687635008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sigge Shorts', 'Shorts in sweatshirt fabric made from a cotton blend with an elasticated, drawstring waist, side pockets, an open back pocket and raw, roll-edge hems.', 24.99, '/images/catalog/0687635008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0687635008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0687635008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0687635008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0736767015-S', 'HM-0736767015-M', 'HM-0736767015-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Bosco shorts', 'Knee-length shorts in lightweight, printed sweatshirt fabric with an elasticated drawstring waist, slightly lower crotch, side pockets and a back pocket.', 24.99, '/images/catalog/0736767015.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0736767015-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0736767015-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0736767015-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0452898030-S', 'HM-0452898030-M', 'HM-0452898030-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'MARION-SHORTS', 'Shorts in sweatshirt fabric with an elasticated drawstring waist and side pockets.', 24.99, '/images/catalog/0452898030.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0452898030-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0452898030-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0452898030-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0730012004-S', 'HM-0730012004-M', 'HM-0730012004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Shorts Slim Cash Zip Fly', 'Short, 5-pocket shorts in slightly stretchy denim with a zip fly and sewn-in turn-ups at the hems.', 24.99, '/images/catalog/0730012004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0730012004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0730012004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0730012004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0816759009-S', 'HM-0816759009-M', 'HM-0816759009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Fav polo solid', 'Polo shirt in cotton piqué with a ribbed collar, button placket, short sleeves with ribbed trims, and slits in the sides.', 29.99, '/images/catalog/0816759009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0816759009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0816759009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0816759009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0891007001-S', 'HM-0891007001-M', 'HM-0891007001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'WASABI POLO', 'Short-sleeved polo shirt in cotton piqué with a ribbed collar, zip at the top and short slits in the sides.', 29.99, '/images/catalog/0891007001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0891007001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0891007001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0891007001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0468345022-S', 'HM-0468345022-M', 'HM-0468345022-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PETER SLIM FIT POLO', 'Short-sleeved polo shirt in stretch, cotton-blend jersey with a collar and button placket. Slim fit.', 29.99, '/images/catalog/0468345022.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0468345022-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0468345022-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0468345022-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0623859004-S', 'HM-0623859004-M', 'HM-0623859004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'BASIL polo shirt', 'Short-sleeved polo shirt in cotton piqué with a ribbed collar, two buttons at the top and slits in the sides.', 29.99, '/images/catalog/0623859004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0623859004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0623859004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0623859004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0378124009-S', 'HM-0378124009-M', 'HM-0378124009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'L/S Polo Gnocci TVP', 'Long-sleeved piqué top in fine-knit merino wool with a ribbed collar, button placket and ribbing at the cuffs and hem.', 29.99, '/images/catalog/0378124009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0378124009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0378124009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0378124009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0725358006-S', 'HM-0725358006-M', 'HM-0725358006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PORTOBELLO SS MUSCLE POLO', 'Polo shirt in cotton piqué with a ribbed collar, two buttons at the top, saddle shoulders and short sleeves with ribbed trims. Muscle Fit – a fit designed to showcase the body’s physique with narrow shoulders and tapered sleeves to create a flattering silhouette.', 29.99, '/images/catalog/0725358006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0725358006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0725358006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0725358006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0570004105-S', 'HM-0570004105-M', 'HM-0570004105-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PETER POLO', 'Short-sleeved polo shirt in soft jersey with a collar and button placket.', 29.99, '/images/catalog/0570004105.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0570004105-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0570004105-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0570004105-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0619809002-S', 'HM-0619809002-M', 'HM-0619809002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Polo Jon', 'Short-sleeved polo shirt knitted in a linen blend with a collar, button placket and slits in the sides.', 29.99, '/images/catalog/0619809002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0619809002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0619809002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0619809002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0717608001-S', 'HM-0717608001-M', 'HM-0717608001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'BLUE longsleeve polo', 'Straight-cut top in jersey made from a linen and cotton blend with a ribbed collar, button placket, long sleeves and short slits in the sides.', 29.99, '/images/catalog/0717608001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0717608001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0717608001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0717608001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0656869003-S', 'HM-0656869003-M', 'HM-0656869003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PETER POLO 2 PK', 'Short-sleeved polo shirts in stretch jersey made from a cotton blend with a collar and button placket. Slim fit.', 29.99, '/images/catalog/0656869003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0656869003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0656869003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0656869003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0671599012-S', 'HM-0671599012-M', 'HM-0671599012-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Turner stretch polo', 'Short-sleeved polo shirt in soft cotton piqué with a collar and button placket.', 29.99, '/images/catalog/0671599012.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0671599012-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0671599012-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0671599012-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0747774001-S', 'HM-0747774001-M', 'HM-0747774001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Fav polo fancy', 'Polo shirt in cotton piqué with embroidered details. Collar, a button placket, short sleeves with ribbed trims, and short slits in the sides.', 29.99, '/images/catalog/0747774001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0747774001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0747774001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0747774001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0699924031-S', 'HM-0699924031-M', 'HM-0699924031-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Fav polo', 'Short-sleeved polo shirt in cotton jersey with a collar, button placket and slits in the sides.', 29.99, '/images/catalog/0699924031.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Red', 'HM-0699924031-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Red', 'HM-0699924031-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Red', 'HM-0699924031-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0689113001-S', 'HM-0689113001-M', 'HM-0689113001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Polo SS Chris', 'Short-sleeved polo shirt in textured premium cotton jersey with a ribbed collar, button placket and slits in the sides of the hem.', 29.99, '/images/catalog/0689113001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0689113001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0689113001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0689113001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0873228005-S', 'HM-0873228005-M', 'HM-0873228005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Polo shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Polo shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'COOLIO COOLMAX POLO', 'Polo shirt in piqué made from a cotton blend with a ribbed collar and zip at the top. Short sleeves with ribbed trims, and slits in the sides. The polo shirt incorporates COOLMAX® functional fabric, a unique, soft, comfortable and fast-drying polyester fibre that efficiently wicks moisture while regulating temperature.', 29.99, '/images/catalog/0873228005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0873228005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0873228005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0873228005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0817763003-S', 'HM-0817763003-M', 'HM-0817763003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Foster Unconstructed Blazer', 'Jacket in an airy linen and cotton weave with narrow notch lapels, a chest pocket, patch front pockets and two inner pockets. Two buttons at the front and decorative buttons at the cuffs. Unlined. Slim Fit – a fit that shapes in at the chest and tapers at the waist. This, combined with slightly narrower sleeves, creates a fitted silhouette.', 79.99, '/images/catalog/0817763003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0817763003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0817763003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0817763003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0593758002-S', 'HM-0593758002-M', 'HM-0593758002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Courtney Blazer', 'Two-button jacket in a woven cotton blend with notch lapels and a decorative buttonhole. Chest pocket, flap front pockets, two inner pockets, decorative buttons at the cuffs and a single back vent. Lined. Slim fit that tapers at the chest and waist, which combined with slightly narrower sleeves creates a fitted silhouette.', 79.99, '/images/catalog/0593758002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0593758002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0593758002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0593758002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0631784004-S', 'HM-0631784004-M', 'HM-0631784004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Newton skinny blz3', 'Single-breasted jacket in a stretch dobby weave with peak lapels and a decorative buttonhole. Chest pocket, welt front pockets with a flap and three inner pockets, one with a button. One button at the front, decorative buttons at the cuffs and a single back vent. Lined. Skinny fit – a slightly shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0631784004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0631784004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0631784004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0631784004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0649425001-S', 'HM-0649425001-M', 'HM-0649425001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Alvaro skinny blz', 'Single-breasted jacket in soft, brushed fabric with narrow notch lapels, a chest pocket, jetted front pockets with a flap and three inner pockets, one with a button. One button at the front, decorative buttons at the cuffs and a single back vent. Lined. Skinny fit – a slightly shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0649425001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0649425001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0649425001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0649425001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0810666003-S', 'HM-0810666003-M', 'HM-0810666003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Bate skinny blz', 'Single-breasted jacket in a stretch cotton weave with narrow notch lapels and a decorative buttonhole. Chest pocket, jetted front pockets and two inner pockets. Fastening with one button at the front, decorative buttons at the cuffs and a single back vent. Lined. Skinny Fit – a slightly shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0810666003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0810666003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0810666003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0810666003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0427558009-S', 'HM-0427558009-M', 'HM-0427558009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sagat Slim Blz', 'Single-breasted jacket in a marled cotton weave with peak lapels, a decorative buttonhole, chest pocket, welt front pockets with a flap and one inner pocket. Elbow patches in imitation suede, decorative buttons at the cuffs and a single back vent. Half-lined. Slim fit that tapers at the chest and waist, which combined with slightly narrower sleeves creates a fitted silhouette.', 79.99, '/images/catalog/0427558009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0427558009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0427558009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0427558009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0739112001-S', 'HM-0739112001-M', 'HM-0739112001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Blake regular linen blend blz', 'PREMIUM QUALITY. Single-breasted jacket in a linen and cotton weave with peak lapels, a decorative buttonhole and two buttons at the front. Chest pocket, patch pockets and three inner pockets, one with a button. Decorative buttons at the cuffs and a single back vent. Lined. Regular Fit – a classic fit with good room for movement over the shoulders and chest which, combined with a gently shaped waist creates a comfortable, tailored silhouette.', 79.99, '/images/catalog/0739112001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0739112001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0739112001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0739112001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0715403002-S', 'HM-0715403002-M', 'HM-0715403002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sparling skinny blz', 'Single-breasted jacket in a stretch weave with narrow notch lapels, a chest pocket, welt front pockets with a flap and three inner pockets. One button at the front, decorative buttons at the cuffs and a single back vent. Lined. Skinny fit – a shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0715403002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Other Blue', 'HM-0715403002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Other Blue', 'HM-0715403002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Other Blue', 'HM-0715403002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0638728002-S', 'HM-0638728002-M', 'HM-0638728002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Drake superskinny blz', 'Single-breasted jacket in a stretch weave with narrow notch lapels and two buttons at the front. Chest pocket with a sewn-in decorative handkerchief, welt front pockets and three inner pockets, one with a button. Decorative buttons at the cuffs and a double back vent. Lined. Super skinny fit – a shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0638728002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0638728002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0638728002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0638728002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0593773001-S', 'HM-0593773001-M', 'HM-0593773001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Kim Skinny Fit Blazer', 'Two-button jacket in a stretch weave with narrow notch lapels, a chest pocket, front pockets and two inner pockets. Decorative buttons at the cuffs and a single back vent. Lined. Super Skinny Fit – a shorter style that shapes in at the chest and tapers sharply at the waist. This combined with narrow shoulders and sleeves creates a completely fitted silhouette.', 79.99, '/images/catalog/0593773001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0593773001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0593773001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0593773001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0742188001-S', 'HM-0742188001-M', 'HM-0742188001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Danny skinny blz', 'Single-breasted jacket in a stretch weave with narrow notch lapels and a decorative buttonhole. Chest pocket, flap front pockets and three inner pockets, one with a button. Two buttons at the front, decorative buttons at the cuffs and a single back vent. Lined. Skinny Fit – a slightly shorter style that shapes in at the chest and tapers sharply at the waist. This, combined with narrow shoulders and sleeves, creates a completely fitted silhouette.', 79.99, '/images/catalog/0742188001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0742188001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0742188001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0742188001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0801566002-S', 'HM-0801566002-M', 'HM-0801566002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Clark slim blz', 'Single-breasted jacket in a stretch wool weave with narrow notch lapels, a chest pocket, flap front pockets and three inner pockets, one with a button. Two buttons at the front, decorative buttons at the cuffs and a single back vent. Lined. Slim Fit – a fit that shapes in at the chest and tapers at the waist. This, combined with slightly narrower sleeves, creates a fitted silhouette.', 79.99, '/images/catalog/0801566002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0801566002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0801566002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0801566002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0759595002-S', 'HM-0759595002-M', 'HM-0759595002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Nick muscle fit blz', 'Single-breasted jacket in a stretch weave with narrow notch lapels, a chest pocket, jetted front pockets and one inner pocket. Fastening with one button at the front, decorative buttons at the cuffs and a single back vent. Lined. Muscle Fit – a fit designed to showcase the body’s physique with narrow shoulders, a tapered chest, and sharply tapered waist to create a flattering silhouette.', 79.99, '/images/catalog/0759595002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0759595002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0759595002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0759595002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0768328002-S', 'HM-0768328002-M', 'HM-0768328002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Hampstead slim pin stripe blz', 'Single-breasted jacket woven in a viscose blend with narrow notch lapels, a decorative buttonhole and two buttons at the front. Chest pocket, front pockets and three inner pockets, one with a button. Decorative buttons at the cuffs and a double back vent. Lined. Slim Fit – a fit that tapers at the chest and waist which, combined with slightly narrower sleeves, creates a fitted silhouette.', 79.99, '/images/catalog/0768328002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0768328002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0768328002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0768328002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0892327002-S', 'HM-0892327002-M', 'HM-0892327002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Men - Blazer') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Men - Blazer';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Clark slim blz tech', 'Single-breasted jacket in superstretch fabric made from a wool blend woven in a special way to make it more crease-resistant. Narrow notch lapels, a chest pocket, jetted front pockets with a flap, and three inner pockets, one with a button. Two buttons at the front, decorative buttons at the cuffs and a single back vent. Lined. Slim Fit – a fit that shapes in at the chest and tapers at the waist. This, combined with slightly narrower sleeves, creates a fitted silhouette.', 79.99, '/images/catalog/0892327002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0892327002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0892327002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0892327002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0589880001-S', 'HM-0589880001-M', 'HM-0589880001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Holly t-shirt', 'T-shirt in soft jersey made from a cotton blend with a motif.', 19.99, '/images/catalog/0589880001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0589880001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0589880001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0589880001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0841228003-S', 'HM-0841228003-M', 'HM-0841228003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Whitney tee', 'Straight-cut T-shirt in soft cotton jersey with a narrow, ribbed trim around the neckline.', 19.99, '/images/catalog/0841228003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Orange', 'HM-0841228003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Orange', 'HM-0841228003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Orange', 'HM-0841228003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0854092001-S', 'HM-0854092001-M', 'HM-0854092001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PQ ROLEX LINEN TEE', 'T-shirt in slub linen jersey with a low-cut neckline.', 19.99, '/images/catalog/0854092001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0854092001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0854092001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0854092001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0573284058-S', 'HM-0573284058-M', 'HM-0573284058-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, '1 - PACK', 'Fitted T-shirt in soft organic cotton jersey.', 19.99, '/images/catalog/0573284058.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0573284058-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0573284058-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0573284058-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0615021022-S', 'HM-0615021022-M', 'HM-0615021022-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Luisa tee', 'T-shirt in jersey with a motif.', 19.99, '/images/catalog/0615021022.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0615021022-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0615021022-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0615021022-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0610788004-S', 'HM-0610788004-M', 'HM-0610788004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Vendela V-neck P 4', 'T-shirt in soft organic cotton slub jersey with a V-neck and gently rounded hem.', 19.99, '/images/catalog/0610788004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0610788004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0610788004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0610788004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0772005003-S', 'HM-0772005003-M', 'HM-0772005003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Tilly.', 'Short-sleeved cotton jersey top in a relaxed fit with a slightly wider neckline and a rounded hem.', 19.99, '/images/catalog/0772005003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Orange', 'HM-0772005003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Orange', 'HM-0772005003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Orange', 'HM-0772005003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0516000036-S', 'HM-0516000036-M', 'HM-0516000036-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Agnes LS R-neck', 'Fitted top in stretch jersey with a round neck and long sleeves.', 19.99, '/images/catalog/0516000036.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0516000036-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0516000036-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0516000036-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0573152006-S', 'HM-0573152006-M', 'HM-0573152006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'IZZY+', 'Sports top in fast-drying functional fabric with short cap sleeves.', 19.99, '/images/catalog/0573152006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0573152006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0573152006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0573152006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0685382001-S', 'HM-0685382001-M', 'HM-0685382001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'SC BOOKHOUSE knitted tee', 'STUDIO COLLECTION. Short-sleeved jumper in hole-knit cotton with a ribbed collar, button placket and ribbed trims around the sleeves and hem.', 19.99, '/images/catalog/0685382001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0685382001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0685382001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0685382001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0582216002-S', 'HM-0582216002-M', 'HM-0582216002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Fie top', 'Straight-cut jersey top with short sleeves that end in flounces in woven fabric.', 19.99, '/images/catalog/0582216002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0582216002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0582216002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0582216002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0888546001-S', 'HM-0888546001-M', 'HM-0888546001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Campaign T', 'T-shirt in soft, organic cotton jersey with a round neck, text print motif on the front and gathers in the sides for best fit over the tummy.', 19.99, '/images/catalog/0888546001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0888546001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0888546001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0888546001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0294008040-S', 'HM-0294008040-M', 'HM-0294008040-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Cora T-shirt', 'Gently flared top in soft viscose jersey with short sleeves and a rounded hem.', 19.99, '/images/catalog/0294008040.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0294008040-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0294008040-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0294008040-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0561445005-S', 'HM-0561445005-M', 'HM-0561445005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Billie', 'Short-sleeved, fitted jersey top with a slightly deeper neckline.', 19.99, '/images/catalog/0561445005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0561445005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0561445005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0561445005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0398559008-S', 'HM-0398559008-M', 'HM-0398559008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - T-shirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - T-shirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Molly T-shirt', 'Jersey top with a motif on the front, short sleeves and gathers in the sides for optimum fit.', 19.99, '/images/catalog/0398559008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0398559008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0398559008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0398559008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0867579002-S', 'HM-0867579002-M', 'HM-0867579002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'CS Maja tunic', 'Knee-length tunic woven in an airy cotton and viscose blend. Small, frilled collar, a V-shaped opening with ties at the neckline, short, wide raglan sleeves and gathered seams creating tiers at the hips and hem for added width. Unlined.', 29.99, '/images/catalog/0867579002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Yellow', 'HM-0867579002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Yellow', 'HM-0867579002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Yellow', 'HM-0867579002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0717479002-S', 'HM-0717479002-M', 'HM-0717479002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'P Gita blouse', 'Nursing blouse in a viscose crêpe weave with a unique nursing feature, round neck and wide, 3/4-length sleeves. The design includes a double layer at the top to help retain warmth while allowing easier nursing access.', 29.99, '/images/catalog/0717479002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Pink', 'HM-0717479002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Pink', 'HM-0717479002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Pink', 'HM-0717479002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0637912002-S', 'HM-0637912002-M', 'HM-0637912002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Vida', 'Sleeveless blouse in a soft weave with a small stand-up collar, concealed buttons down the front and open chest pockets. Yoke with a pleat at the back and a rounded hem. Slightly longer at the back.', 29.99, '/images/catalog/0637912002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0637912002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0637912002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0637912002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0705973002-S', 'HM-0705973002-M', 'HM-0705973002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Bonjour jaquard blouse', 'V-neck blouse in a jacquard weave with a wrapover front with a concealed button, hook-and-eye fastening and narrow ties at the side. Long sleeves with buttoned cuffs, a seam at the waist and a gently flared peplum.', 29.99, '/images/catalog/0705973002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0705973002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0705973002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0705973002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0791810001-S', 'HM-0791810001-M', 'HM-0791810001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Obelia top', 'Cropped blouse in a patterned cotton weave with a sweetheart neckline and elastication at the shoulders. Short balloon sleeves with elastication and a frill trim. Twisted detail at the front and a concealed zip at the back.', 29.99, '/images/catalog/0791810001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0791810001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0791810001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0791810001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0660164001-S', 'HM-0660164001-M', 'HM-0660164001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Gunnar halterneck top', 'Top in an airy cotton weave with flounces at the top, narrow ties that fasten at the back of the neck and elastication at the top of the back.', 29.99, '/images/catalog/0660164001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0660164001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0660164001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0660164001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0747984001-S', 'HM-0747984001-M', 'HM-0747984001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Riviera L/S', 'Blouse in a viscose weave with a draped front, sewn-in ties at one side and an opening with a button at the back of the neck. Long sleeves with a flounce at the cuffs, a seam at the hips and a gently flared lower section.', 29.99, '/images/catalog/0747984001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0747984001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0747984001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0747984001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0535478004-S', 'HM-0535478004-M', 'HM-0535478004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dollar', 'Short-sleeved top in a crêpe weave with an opening and button at the back of the neck.', 29.99, '/images/catalog/0535478004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellow', 'HM-0535478004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellow', 'HM-0535478004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellow', 'HM-0535478004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0747785002-S', 'HM-0747785002-M', 'HM-0747785002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Moon blouse', 'Blouse in a airy cotton weave with broderie anglaise and a scalloped hem. V-neck with a wide, scalloped flounce around the neckline and a yoke with scalloped flounces at the back. Long sleeves with narrow elastication and a scalloped flare at the cuffs.', 29.99, '/images/catalog/0747785002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0747785002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0747785002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0747785002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0635139002-S', 'HM-0635139002-M', 'HM-0635139002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Nightinggale', 'Wide blouse in woven fabric with inset lace trims, a small, frilled collar and gathered yoke front and back. Buttons down the front and long puff sleeves with a button and frill at the cuffs.', 29.99, '/images/catalog/0635139002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0635139002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0635139002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0635139002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0830365002-S', 'HM-0830365002-M', 'HM-0830365002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Anais.', 'Blouse in woven fabric with a sweetheart neckline and long puff sleeves that are elasticated at the top and have a covered button at the cuffs. Gathered elastication at the front and down the sides and a smocked section at the back. Unlined.', 29.99, '/images/catalog/0830365002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0830365002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0830365002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0830365002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0609595002-S', 'HM-0609595002-M', 'HM-0609595002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Human Gods', 'Short, wide blouse in plumeti chiffon with an opening at the front and short sleeves with flared flounces. Opening and button at the back of the neck and a seam at the hem with a double flounce.', 29.99, '/images/catalog/0609595002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Orange', 'HM-0609595002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Orange', 'HM-0609595002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Orange', 'HM-0609595002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0869237001-S', 'HM-0869237001-M', 'HM-0869237001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Emereld top', 'Blouse in an airy, crinkled weave. Low-cut back with a small frill trim and wide ties at the back. Short puff sleeves with narrow elastication, and a gathered seam under the bust for added width. Jersey lining.', 29.99, '/images/catalog/0869237001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0869237001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0869237001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0869237001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0627197001-S', 'HM-0627197001-M', 'HM-0627197001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Gaby Blouse', 'Short-sleeved blouse in a crêpe weave with a drawstring V-neck, short sleeves with a seam and flounced trim, and an asymmetric seam at the hem with a flounce.', 29.99, '/images/catalog/0627197001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0627197001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0627197001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0627197001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0702982001-S', 'HM-0702982001-M', 'HM-0702982001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Blouse') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Blouse';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Aladdin blouse', 'Blouse in an airy jacquard weave with a small frilled collar, buttons down the front and short puff sleeves with a narrow, buttoned cuff. Unlined.', 29.99, '/images/catalog/0702982001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0702982001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0702982001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0702982001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0740457003-S', 'HM-0740457003-M', 'HM-0740457003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Johnny knitted jumper', 'Wide jumper in a rib-knit nylon blend with a deep V-neck front and back, low dropped shoulders, long sleeves and wide ribbing at the cuffs.', 39.99, '/images/catalog/0740457003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Yellow', 'HM-0740457003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Yellow', 'HM-0740457003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Yellow', 'HM-0740457003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0702807005-S', 'HM-0702807005-M', 'HM-0702807005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Ladybird crewneck', 'Jumper in a fine knit containing some wool with ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0702807005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0702807005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0702807005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0702807005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0657795002-S', 'HM-0657795002-M', 'HM-0657795002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Golden retriver jacquard', 'Jumper in a soft jacquard knit containing some wool with long raglan sleeves and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0657795002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0657795002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0657795002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0657795002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0637661004-S', 'HM-0637661004-M', 'HM-0637661004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Ludwig', 'Wide jumper in a soft rib knit with wide ribbing around the neckline, dropped shoulders and long, slightly wider sleeves. Slightly longer at the back.', 39.99, '/images/catalog/0637661004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0637661004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0637661004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0637661004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0774552010-S', 'HM-0774552010-M', 'HM-0774552010-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PQ GRACE SILK MIX TANK', 'Vest top in airy, ribbed jersey made from a soft silk and viscose blend with a low-cut neckline at the back.', 39.99, '/images/catalog/0774552010.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Pink', 'HM-0774552010-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Pink', 'HM-0774552010-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Pink', 'HM-0774552010-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0752889001-S', 'HM-0752889001-M', 'HM-0752889001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'CNY JOEY FRILL CREW', 'Top in soft sweatshirt fabric with a lace trim and pleated frill at the front. Low dropped shoulders, long sleeves and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0752889001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Red', 'HM-0752889001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Red', 'HM-0752889001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Red', 'HM-0752889001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0777148005-S', 'HM-0777148005-M', 'HM-0777148005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Thomas PREMIUM', 'Slightly boxy jumper knitted in a soft, fluffy wool blend with dropped shoulders, long, wide sleeves and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0777148005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0777148005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0777148005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0777148005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0687601002-S', 'HM-0687601002-M', 'HM-0687601002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PRICE CREW', 'Top in soft sweatshirt fabric with dropped shoulders, long sleeves and ribbing around the neckline, cuffs and hem. Soft brushed inside.', 39.99, '/images/catalog/0687601002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0687601002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0687601002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0687601002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0816832006-S', 'HM-0816832006-M', 'HM-0816832006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'carly v-neck(1)', 'Jumper in a soft, fine, airy knit with a V-neck and long raglan sleeves. Ribbing around the neckline, cuffs and hem, and short slits in the sides. Slightly longer at the back.', 39.99, '/images/catalog/0816832006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Orange', 'HM-0816832006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Orange', 'HM-0816832006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Orange', 'HM-0816832006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0537346004-S', 'HM-0537346004-M', 'HM-0537346004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Ridge', 'Oversized jumper in a soft knit with a deep V-neck, long raglan sleeves and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0537346004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Green', 'HM-0537346004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Green', 'HM-0537346004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Green', 'HM-0537346004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0825994001-S', 'HM-0825994001-M', 'HM-0825994001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Seth sweater', 'Jumper in a soft, fine knit with an extended section at the hem in a cotton weave. Dropped shoulders, long sleeves and ribbing around the neckline and cuffs.', 39.99, '/images/catalog/0825994001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0825994001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0825994001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0825994001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0732222003-S', 'HM-0732222003-M', 'HM-0732222003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Techno', 'Jumper in a soft, fine knit containing some wool with a V-neck, a visible seam front and back, dropped shoulders and long sleeves. The jumper is made partly from recycled polyester.', 39.99, '/images/catalog/0732222003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellowish Brown', 'HM-0732222003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellowish Brown', 'HM-0732222003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellowish Brown', 'HM-0732222003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0719589004-S', 'HM-0719589004-M', 'HM-0719589004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dolores', 'Jumper in a soft, fine-knit viscose blend with a round neckline, buttons on the shoulders and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0719589004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0719589004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0719589004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0719589004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0733112005-S', 'HM-0733112005-M', 'HM-0733112005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Fern', 'Ribbed, off-the-shoulder top in fine-knit stretch fabric with short sleeves.', 39.99, '/images/catalog/0733112005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0733112005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0733112005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0733112005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0793385007-S', 'HM-0793385007-M', 'HM-0793385007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Sweater') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Sweater';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'XMAS Cherry sweater', 'Jumper in a soft, fine knit with an intarsia-knit front and ribbing around the neckline, cuffs and hem.', 39.99, '/images/catalog/0793385007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0793385007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0793385007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0793385007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0519856008-S', 'HM-0519856008-M', 'HM-0519856008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Vermont (1)', 'Cardigan in a soft mohair-blend knit with dropped shoulders, front pockets and no buttons.', 39.99, '/images/catalog/0519856008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0519856008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0519856008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0519856008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0874818003-S', 'HM-0874818003-M', 'HM-0874818003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pumba FUP', 'Longer-style cardigan in a rib knit containing some wool with a drawstring hood, welt side pockets and a zip down the front. Relaxed fit with dropped shoulders, long sleeves and wide ribbing at the cuffs and hem.', 39.99, '/images/catalog/0874818003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0874818003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0874818003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0874818003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0708910002-S', 'HM-0708910002-M', 'HM-0708910002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Oscar', 'Cardigan in a fine knit containing some wool with open front pockets and no buttons. The polyester content of the cardigan is recycled.', 39.99, '/images/catalog/0708910002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Green', 'HM-0708910002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Green', 'HM-0708910002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Green', 'HM-0708910002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0580768001-S', 'HM-0580768001-M', 'HM-0580768001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lux throw-on', 'Cardigan in a soft, loose knit containing some mohair with dropped shoulders, long sleeves and no buttons.', 39.99, '/images/catalog/0580768001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0580768001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0580768001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0580768001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0552866008-S', 'HM-0552866008-M', 'HM-0552866008-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Maria throwon', 'Cardigan in a soft, textured-knit cotton blend with dropped shoulders, long sleeves and concealed pockets in the side seams. No buttons.', 39.99, '/images/catalog/0552866008.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0552866008-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0552866008-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0552866008-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0808295001-S', 'HM-0808295001-M', 'HM-0808295001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Chess cardigan', 'Cardigan knitted in a soft viscose blend with a V-neck front and back, press-studs down the front, low dropped shoulders and long, wide sleeves.', 39.99, '/images/catalog/0808295001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0808295001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0808295001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0808295001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0863595002-S', 'HM-0863595002-M', 'HM-0863595002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Baraboom', 'Long cardigan in a soft, fine knit containing some wool with dropped shoulders, long sleeves and ribbing at the cuffs, hem and back of the neck. No buttons. The polyester content of the cardigan is recycled.', 39.99, '/images/catalog/0863595002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0863595002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0863595002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0863595002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0522655001-S', 'HM-0522655001-M', 'HM-0522655001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Spud', 'Cardigan in a soft rib knit containing some wool with a shawl collar, low dropped shoulders, long sleeves and front pockets.', 39.99, '/images/catalog/0522655001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0522655001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0522655001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0522655001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0660599002-S', 'HM-0660599002-M', 'HM-0660599002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Baraboom (1)', 'Long cardigan in a soft, fine knit with long sleeves and ribbing at the cuffs and hem. No buttons.', 39.99, '/images/catalog/0660599002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0660599002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0660599002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0660599002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0739334004-S', 'HM-0739334004-M', 'HM-0739334004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Make him pay for it PREMIUM', 'Long cardigan knitted in a soft wool and alpaca blend with low dropped shoulders, long, wide sleeves and ribbing around the cuffs and hem. No buttons.', 39.99, '/images/catalog/0739334004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0739334004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0739334004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0739334004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0504152009-S', 'HM-0504152009-M', 'HM-0504152009-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Friend', 'Cardigan in a soft, fine-knit viscose blend with dropped shoulders and long sleeves. No buttons.', 39.99, '/images/catalog/0504152009.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0504152009-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0504152009-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0504152009-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0802598002-S', 'HM-0802598002-M', 'HM-0802598002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PQ VALENTINA JUMPER', 'Fitted jumper in soft, fine-knit, ribbed cashmere with 3/4-length sleeves and ribbing around the neckline.', 39.99, '/images/catalog/0802598002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0802598002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0802598002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0802598002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0905492001-S', 'HM-0905492001-M', 'HM-0905492001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'LOGG Maltese cardigan', 'Long cardigan in a soft knit containing some wool with dropped shoulders and patch front pockets. No buttons. The polyester content of the cardigan is recycled.', 39.99, '/images/catalog/0905492001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0905492001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0905492001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0905492001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0561297001-S', 'HM-0561297001-M', 'HM-0561297001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'K Snowcap EQ', 'Cardigan in a soft, fine knit with long sleeves, ribbing at the cuffs and hem and no buttons.', 39.99, '/images/catalog/0561297001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0561297001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0561297001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0561297001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0842952001-S', 'HM-0842952001-M', 'HM-0842952001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Cardigan') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Cardigan';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Barbaris', 'Long cardigan in a soft fine knit containing some wool with dropped shoulders, long, wide sleeves and ribbing at the cuffs and hem. No buttons. The polyester content of the cardigan is recycled.', 39.99, '/images/catalog/0842952001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0842952001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0842952001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0842952001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0751471027-S', 'HM-0751471027-M', 'HM-0751471027-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pluto RW slacks (1)', 'Ankle-length cigarette trousers in a stretch weave with a zip fly, concealed hook-and-eye fastening, and regular waist with concealed elastication. Side pockets, fake back pockets and tapered legs.', 44.99, '/images/catalog/0751471027.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0751471027-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0751471027-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0751471027-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0556137002-S', 'HM-0556137002-M', 'HM-0556137002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Tove tregging.', 'Treggings in stretch twill with a regular waist, visible zip in one side and a fake welt back pocket.', 44.99, '/images/catalog/0556137002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0556137002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0556137002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0556137002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0900236002-S', 'HM-0900236002-M', 'HM-0900236002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Girlfriend RW ankle Petite', '5-pocket, ankle-length jeans in washed, superstretch denim. Slightly looser fit with a regular waist, zip fly and button, slightly lower crotch and tapered legs. Some of the cotton content of the jeans is recycled.', 44.99, '/images/catalog/0900236002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0900236002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0900236002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0900236002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0652274001-S', 'HM-0652274001-M', 'HM-0652274001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Citrus trousers', 'Calf-length trousers in a patterned viscose weave with a sheen. High waist, concealed hook-and-eye fasteners, zip fly, side pockets and straight, wide legs with creases.', 44.99, '/images/catalog/0652274001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0652274001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0652274001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0652274001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0900422001-S', 'HM-0900422001-M', 'HM-0900422001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ED Phoenix trouser', 'Trousers in a soft, fine knit containing some wool with covered elastication and a drawstring at the waist, side pockets and tapered legs with short slits at the hems.', 44.99, '/images/catalog/0900422001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0900422001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0900422001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0900422001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0857030004-S', 'HM-0857030004-M', 'HM-0857030004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, '&denim shaping ultra HW ancle', '5-pocket, ankle-length jeans in washed, stretch denim with an extra-high waist, zip fly and button and skinny legs. Shaping – denim with a stretch function that holds in and shapes the waist, thighs and bum while keeping the jeans in shape.', 44.99, '/images/catalog/0857030004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0857030004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0857030004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0857030004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0711694001-S', 'HM-0711694001-M', 'HM-0711694001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Milly plisse trs straight HW', 'Pleated trousers in jersey with a slight sheen. High elasticated waist and wide, straight legs with raw-edge hems.', 44.99, '/images/catalog/0711694001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0711694001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0711694001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0711694001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0708311011-S', 'HM-0708311011-M', 'HM-0708311011-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'vermont fancy slacks (1)', 'Ankle-length trousers in woven fabric with creases, a regular waist, hook-and-eye fastener and zip fly. Diagonal side pockets and fake welt back pockets.', 44.99, '/images/catalog/0708311011.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0708311011-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0708311011-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0708311011-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0765657001-S', 'HM-0765657001-M', 'HM-0765657001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sandy', 'Jersey trousers with a regular, elasticated waist and straight, wide legs.', 44.99, '/images/catalog/0765657001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0765657001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0765657001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0765657001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0551260001-S', 'HM-0551260001-M', 'HM-0551260001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Star highwaist trs', 'Ankle-length trousers in a stretch weave with a high, pleat-fronted waist, zip fly with a hook-and-eye fastening, side pockets and welt back pockets.', 44.99, '/images/catalog/0551260001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0551260001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0551260001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0551260001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0605563002-S', 'HM-0605563002-M', 'HM-0605563002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Skinny ankle RW colour', 'Ankle-length trousers in washed stretch twill with fake front pockets, real back pockets and tapered legs. Jersey ribbing at the waist for best fit.', 44.99, '/images/catalog/0605563002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0605563002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0605563002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0605563002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0695545007-S', 'HM-0695545007-M', 'HM-0695545007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Milk RW slacks', 'Cigarette trousers in stretch twill with an elasticated waist, fake fly, diagonal side pockets, a fake welt back pocket and ankle-length legs with creases.', 44.99, '/images/catalog/0695545007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0695545007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0695545007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0695545007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0615794001-S', 'HM-0615794001-M', 'HM-0615794001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, '&DENIM Skinny LW elite', '5-pocket skinny-fit, low-rise jeans in washed denim with worn details, and a zip fly and button.', 44.99, '/images/catalog/0615794001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0615794001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0615794001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0615794001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0844111001-S', 'HM-0844111001-M', 'HM-0844111001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'SC STEIN denim', 'STUDIO COLLECTION. 5-pocket jeans in organic cotton denim. Fitted at the top with a high waist, zip fly and button and straight legs.', 44.99, '/images/catalog/0844111001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0844111001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0844111001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0844111001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0590869003-S', 'HM-0590869003-M', 'HM-0590869003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Trousers') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Trousers';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Snake bite', 'Stretch twill trousers in a Tencel™ lyocell blend with fake back pockets, visible button fly and slim legs with decorative stitching at the knees and a zip at the hems.', 44.99, '/images/catalog/0590869003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0590869003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0590869003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0590869003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0684080002-S', 'HM-0684080002-M', 'HM-0684080002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Grimsby', 'Knee-length coat in a brushed weave with narrow notch lapels, a concealed press-stud fastening, dropped shoulders and flap front pockets. Tape-trimmed inner seams. Unlined.', 69.99, '/images/catalog/0684080002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0684080002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0684080002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0684080002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0549504004-S', 'HM-0549504004-M', 'HM-0549504004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'York parka', 'Short, padded parka in woven fabric with a sheen, with a lined hood with a wide faux fur trim, a zip and wind flap with concealed press-studs down the front and handwarmer pockets with a flap and press-stud. Concealed drawstring at the waist and elastication at the cuffs. Lined.', 69.99, '/images/catalog/0549504004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0549504004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0549504004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0549504004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0877845002-S', 'HM-0877845002-M', 'HM-0877845002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mat pile coat', 'Short coat in soft faux shearling with large notch lapels with a buttonhole, concealed press-studs down the front and discreet pockets in the side seams. Relaxed fit with low dropped shoulders and wide, straight sleeves. Recycled polyester lining.', 69.99, '/images/catalog/0877845002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0877845002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0877845002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0877845002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0804631001-S', 'HM-0804631001-M', 'HM-0804631001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jazz fur jacket', 'Faux fur jacket with a concealed hook-and-eye fastening at the front and discreet side pockets. Slightly longer at the back. Lined.', 69.99, '/images/catalog/0804631001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Turquoise', 'HM-0804631001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Turquoise', 'HM-0804631001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Turquoise', 'HM-0804631001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0648932002-S', 'HM-0648932002-M', 'HM-0648932002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'DIV Oribi kimono', 'Straight-cut kimono in woven fabric with a pattern at the hem, cut-out sections under the arms and no fasteners.', 69.99, '/images/catalog/0648932002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0648932002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0648932002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0648932002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0785453001-S', 'HM-0785453001-M', 'HM-0785453001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Parrot Jacket', 'Lightly padded parka in woven fabric with a hood lined with faux fur and a zip with a wind flap and buttons down the front. Drawstring below the bust and at the hem, flap front pockets and inner ribbing at the cuffs. Lined.', 69.99, '/images/catalog/0785453001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0785453001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0785453001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0785453001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0542730007-S', 'HM-0542730007-M', 'HM-0542730007-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Christy Pile Jacket (1)', 'Jacket in soft pile with a high stand-up collar, concealed zip down the front, side pockets and inner ribbing at the cuffs. Lined.', 69.99, '/images/catalog/0542730007.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0542730007-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0542730007-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0542730007-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0690993001-S', 'HM-0690993001-M', 'HM-0690993001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Rioja Short Parka', 'Short, hooded parka in a pima cotton weave with a drawstring at the top, zip and wind flap with concealed press-studs down the front and long raglan sleeves with elasticated cuffs. Flap side pockets with a concealed press-stud and a concealed drawstring at the hem. Lined.', 69.99, '/images/catalog/0690993001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0690993001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0690993001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0690993001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0757333004-S', 'HM-0757333004-M', 'HM-0757333004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Drums', 'Jacket in a textured weave with fringe trims, decorative chest pockets and front pockets with a metal button. No buttons. Lined.', 69.99, '/images/catalog/0757333004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Pink', 'HM-0757333004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Pink', 'HM-0757333004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Pink', 'HM-0757333004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0659460001-S', 'HM-0659460001-M', 'HM-0659460001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Joel light down jacket', 'Fitted, quilted, lightweight jacket with a small stand-up collar, zip down the front and front pockets. Filling 80% down and 20% feathers. Supplied with a practical storage bag with an elasticated drawstring. Size of bag 11x24.5 cm.', 69.99, '/images/catalog/0659460001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0659460001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0659460001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0659460001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0668537001-S', 'HM-0668537001-M', 'HM-0668537001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Doutzen', 'Long coat in pile with narrow notch lapels, a concealed press-stud fastening at the front and pockets in the side seams. Lined.', 69.99, '/images/catalog/0668537001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0668537001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0668537001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0668537001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0752228002-S', 'HM-0752228002-M', 'HM-0752228002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Sigge Fur Coat', 'Coat in soft pile with notch lapels, concealed press-studs down the front and side pockets. Unlined.', 69.99, '/images/catalog/0752228002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Red', 'HM-0752228002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Red', 'HM-0752228002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Red', 'HM-0752228002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0886862001-S', 'HM-0886862001-M', 'HM-0886862001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Jupiter short parka CN', 'Short, wide parka in nylon with a high collar, zip down the front and a wind flap with concealed hook and loop fastenings. Yoke at the front and back, large flap front pockets and wide sleeves with a tab and concealed hook and loop fastening at the cuffs. Recycled polyester lining.', 69.99, '/images/catalog/0886862001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0886862001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0886862001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0886862001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0797419001-S', 'HM-0797419001-M', 'HM-0797419001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'D3 PE CHER SILK ROBE', 'Dressing gown in softly draping silk with a detachable tie belt at the waist and short sleeves with turn-ups.', 69.99, '/images/catalog/0797419001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Yellow', 'HM-0797419001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Yellow', 'HM-0797419001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Yellow', 'HM-0797419001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0869706006-S', 'HM-0869706006-M', 'HM-0869706006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Jacket') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Jacket';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Basket coat', 'Straight-cut coat in a soft weave with notch lapels, a one-button fastening, diagonal welt front pockets, and a single back vent. Unlined. The polyester content of the coat is recycled.', 69.99, '/images/catalog/0869706006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0869706006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0869706006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0869706006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0691539002-S', 'HM-0691539002-M', 'HM-0691539002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Trust', 'Pea coat in woven fabric containing some wool with a collar, decorative shoulder tabs and loose yoke at the back. Detachable belt with a plastic fastener at the waist, an adjustable tab at the cuffs, and a single back vent. Lined.', 89.99, '/images/catalog/0691539002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0691539002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0691539002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0691539002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0661910001-S', 'HM-0661910001-M', 'HM-0661910001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Haven fur', 'Coat in soft faux fur with a collar, concealed press-studs down the front and side pockets. Lined.', 89.99, '/images/catalog/0661910001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0661910001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0661910001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0661910001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0690593002-S', 'HM-0690593002-M', 'HM-0690593002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Cloud jacket', 'Double-breasted coat in a felted wool blend with notch lapels and flap front pockets. Lined.', 89.99, '/images/catalog/0690593002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0690593002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0690593002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0690593002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0688411001-S', 'HM-0688411001-M', 'HM-0688411001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PE EVA FAKE FUR', 'Knee-length coat in soft faux fur with notch lapels, hook-and-eye fasteners at the front, and side pockets. Lined.', 89.99, '/images/catalog/0688411001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0688411001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0688411001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0688411001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0697031001-S', 'HM-0697031001-M', 'HM-0697031001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Tudor', 'Shorter-style, double-breasted trenchcoat in woven fabric with a collar, shoulder tabs and a loose yoke at the back. Side pockets, a detachable belt at the waist, an adjustable tab and buckle at the cuffs, and a single back vent. Lined.', 89.99, '/images/catalog/0697031001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0697031001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0697031001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0697031001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0789119002-S', 'HM-0789119002-M', 'HM-0789119002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Nala Coat', 'Knee-length coat in soft, felted fabric with a stand-up collar, concealed covered press-studs down the front and a detachable tie belt at the waist. Welt side pockets, decorative seams at the cuffs and a single back vent. Lined.', 89.99, '/images/catalog/0789119002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Grey', 'HM-0789119002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Grey', 'HM-0789119002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Grey', 'HM-0789119002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0578470001-S', 'HM-0578470001-M', 'HM-0578470001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Devon coat', 'Coat in a sturdy wool blend with notch lapels, concealed double buttons at the front, concealed pockets in the side seam and a single back vent. Soft, detachable belt with a metal buckle. Lined.', 89.99, '/images/catalog/0578470001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0578470001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0578470001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0578470001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0637940003-S', 'HM-0637940003-M', 'HM-0637940003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Mary Coat', 'Double-breasted coat in felted fabric with a collar and decorative stitching front and back. Decorative flaps at the waist, pockets in the side seams and a single back vent. Lined.', 89.99, '/images/catalog/0637940003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0637940003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0637940003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0637940003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0916775002-S', 'HM-0916775002-M', 'HM-0916775002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Teckning coat', 'Oversized, one-button coat in a soft, felted wool blend with narrow notch lapels, flap front pockets and high slits in the sides. Unlined. The wool and polyester content of the coat are recycled.', 89.99, '/images/catalog/0916775002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0916775002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0916775002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0916775002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0930486001-S', 'HM-0930486001-M', 'HM-0930486001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dorothy check coat', 'Fitted coat in a soft, felted wool blend with notch lapels and fastenings at the front with one visible and one concealed button. Pockets in the side seams and a single back vent. Lined.', 89.99, '/images/catalog/0930486001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Orange', 'HM-0930486001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Orange', 'HM-0930486001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Orange', 'HM-0930486001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0777467002-S', 'HM-0777467002-M', 'HM-0777467002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ED Marianne Short (1)', 'Double-breasted, fitted jacket in felted fabric with a high stand-up collar, decorative stitching front and back, side pockets and a decorative tab at the cuffs. Lined.', 89.99, '/images/catalog/0777467002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0777467002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0777467002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0777467002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0819915001-S', 'HM-0819915001-M', 'HM-0819915001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Dawn fur coat', 'Straight-cut, double-breasted coat in soft faux fur with wide notch lapels, side pockets, dropped shoulders and long, wide sleeves. Lined.', 89.99, '/images/catalog/0819915001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0819915001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0819915001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0819915001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0577431001-S', 'HM-0577431001-M', 'HM-0577431001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Hoody coat', 'Long coat in a wool blend with a lined hood, side pockets, a tie belt at the waist and no fasteners. Lined.', 89.99, '/images/catalog/0577431001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Beige', 'HM-0577431001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Beige', 'HM-0577431001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Beige', 'HM-0577431001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0794971002-S', 'HM-0794971002-M', 'HM-0794971002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Arthur Jacket', 'Jacket in soft, felted fabric with decorative stitching, a high collar and concealed press-studs at the front. Detachable tie belt at the waist and front pockets. Lined.', 89.99, '/images/catalog/0794971002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0794971002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0794971002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0794971002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0839996001-S', 'HM-0839996001-M', 'HM-0839996001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Coat') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Coat';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Louise wool coat', 'Straight-cut coat in wool with a detachable drawstring hood, concealed press-studs down the front and a yoke at the back. Long raglan sleeves, welt side pockets and a concealed drawstring at the waist. Unlined.', 89.99, '/images/catalog/0839996001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0839996001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0839996001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0839996001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0456011001-S', 'HM-0456011001-M', 'HM-0456011001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'HW shorts', '5-pocket shorts in stretch denim with a zip fly and button, and raw-edge, frayed hems.', 24.99, '/images/catalog/0456011001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0456011001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0456011001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0456011001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0764994002-S', 'HM-0764994002-M', 'HM-0764994002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lizzy shorts', 'High-waisted shorts in woven fabric with a belt, zip fly with a hook-and-eye fastener, side pockets and fake back pockets.', 24.99, '/images/catalog/0764994002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Orange', 'HM-0764994002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Orange', 'HM-0764994002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Orange', 'HM-0764994002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0612481004-S', 'HM-0612481004-M', 'HM-0612481004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ED Pamela (1)', 'Short, 5-pocket, high-waisted shorts in washed denim with worn details, a button fly and sewn-in, raw-edge turn-ups at the hems.', 24.99, '/images/catalog/0612481004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0612481004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0612481004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0612481004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0772349003-S', 'HM-0772349003-M', 'HM-0772349003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Glamping.(1)', 'Short shorts in lightweight sweatshirt fabric with an elasticated, drawstring jersey waistband, side pockets and rounded hems.', 24.99, '/images/catalog/0772349003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0772349003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0772349003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0772349003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0885072001-S', 'HM-0885072001-M', 'HM-0885072001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Selena linen shorts', 'Shorts in a linen and viscose weave. High waist with belt loops where the front ones can be unfastened, a zip fly and a concealed hook-and-eye fastening. Diagonal side pockets, fake back pockets and wide legs.', 24.99, '/images/catalog/0885072001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0885072001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0885072001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0885072001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0633470002-S', 'HM-0633470002-M', 'HM-0633470002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Miss Fancy Shorts', 'Short, high-waisted shorts in a soft weave with a detachable tie belt, concealed hook-and-eye fastener and zip fly. Pleats at the top, side pockets and a fake back pocket.', 24.99, '/images/catalog/0633470002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0633470002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0633470002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0633470002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0478972005-S', 'HM-0478972005-M', 'HM-0478972005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ED Hotpants (1)', 'Short 5-pocket shorts in washed stretch denim with hard-worn details, a regular waist, zip fly with a button at the waist and raw-edge hems.', 24.99, '/images/catalog/0478972005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Blue', 'HM-0478972005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Blue', 'HM-0478972005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Blue', 'HM-0478972005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0761414001-S', 'HM-0761414001-M', 'HM-0761414001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Varys brodery anglais shorts', 'Shorts in a cotton weave with broderie anglaise. Elasticated waist with a twisted, tasselled drawstring, side pockets and scalloped hems. Cotton poplin lining.', 24.99, '/images/catalog/0761414001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'White', 'HM-0761414001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'White', 'HM-0761414001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'White', 'HM-0761414001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0665300005-S', 'HM-0665300005-M', 'HM-0665300005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'W ED TEQUILA SHORTS EQ', 'Short 5-pocket shorts in stretch cotton twill with a regular waist, zip fly and button, and sewn-in turn-ups at the hems.', 24.99, '/images/catalog/0665300005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Beige', 'HM-0665300005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Beige', 'HM-0665300005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Beige', 'HM-0665300005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0599719056-S', 'HM-0599719056-M', 'HM-0599719056-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Hudson shorts TVP', 'Short shorts in woven fabric with a zip fly and button, side pockets and fake welt back pockets.', 24.99, '/images/catalog/0599719056.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0599719056-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0599719056-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0599719056-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0861514001-S', 'HM-0861514001-M', 'HM-0861514001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Island HW bermuda', 'Wide, high-waisted, knee-length shorts in woven fabric containing some linen. Wide waistband with buttons at the waist, a safety button inside and belt loops. Zip fly, diagonal side pockets, welt back pockets and straight legs with pleats for added width.', 24.99, '/images/catalog/0861514001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0861514001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0861514001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0861514001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0737852001-S', 'HM-0737852001-M', 'HM-0737852001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Pippi shorts', 'Shorts in woven fabric with a high waist, pleats at the front, zip fly and hook-and-eye fastening. Sewn-in belt, side pockets and fake back pockets.', 24.99, '/images/catalog/0737852001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0737852001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0737852001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0737852001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0691479002-S', 'HM-0691479002-M', 'HM-0691479002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Love shorts', 'Chino shorts in a slightly stretchy cotton weave with low ribbing at the waist, side pockets, fake welt back pockets and sewn-in turn-ups at the hems.', 24.99, '/images/catalog/0691479002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0691479002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0691479002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0691479002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0652999001-S', 'HM-0652999001-M', 'HM-0652999001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'MC Gina shorts', 'Shorts in a checked weave with an extended waistband, zip fly and concealed hook-and-eye fastening. Welt side pockets, fake back pockets and sewn-in turn-ups at the hems.', 24.99, '/images/catalog/0652999001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Grey', 'HM-0652999001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Grey', 'HM-0652999001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Grey', 'HM-0652999001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0640136001-S', 'HM-0640136001-M', 'HM-0640136001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Shorts') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Shorts';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Latte Shorts', 'Short shorts in woven fabric with a slight sheen. Side pockets, a fake fly and sewn-in turn-ups at the hems. Soft jersey ribbing at the waist for optimum comfort.', 24.99, '/images/catalog/0640136001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0640136001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0640136001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0640136001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0557793004-S', 'HM-0557793004-M', 'HM-0557793004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Croco tunic dress frill', 'Short-sleeved, straight-cut tunic in light sweatshirt fabric with cotton poplin flounces.', 49.99, '/images/catalog/0557793004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0557793004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0557793004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0557793004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0777628001-S', 'HM-0777628001-M', 'HM-0777628001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Tuna', 'Long dress in airy, patterned, lightly crinkled chiffon with a narrow stand-up collar, buttons at the top and long sleeves with covered elastication at the cuffs. Gathered seam at the waist and a skirt with a flounce at the hem. V-neck, jersey inner dress with narrow adjustable shoulder straps.', 49.99, '/images/catalog/0777628001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Beige', 'HM-0777628001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Beige', 'HM-0777628001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Beige', 'HM-0777628001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0758784001-S', 'HM-0758784001-M', 'HM-0758784001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'EDC Frutti dress', 'Long dress in a Tencel™ lyocell and viscose weave with lace sections. Round neckline at the front, an open section at the back with narrow ties at the back of the neck, a gathered seam at the waist and gently flared skirt. Unlined.', 49.99, '/images/catalog/0758784001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Orange', 'HM-0758784001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Orange', 'HM-0758784001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Orange', 'HM-0758784001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0610601001-S', 'HM-0610601001-M', 'HM-0610601001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lacienne dress', 'Short, straight-cut lace dress with a round neck, opening with a concealed button at the back of the neck, padded shoulders and 3/4-length sleeves. Lined.', 49.99, '/images/catalog/0610601001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Red', 'HM-0610601001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Red', 'HM-0610601001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Red', 'HM-0610601001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0880714002-S', 'HM-0880714002-M', 'HM-0880714002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Eggsy dress', 'Short, A-line dress in woven fabric with a sheen. Square neckline, voluminous flutter sleeves and a gathered seam and flounce at the hem for added volume. Lined.', 49.99, '/images/catalog/0880714002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0880714002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0880714002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0880714002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0606800004-S', 'HM-0606800004-M', 'HM-0606800004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Chiba', 'Long dress with a lace bodice partly lined in satin with side support and a concealed zip in one side. Short cap sleeves, a grosgrain seam at the waist and a lined, pleated skirt in chiffon.', 49.99, '/images/catalog/0606800004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0606800004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0606800004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0606800004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0856863001-S', 'HM-0856863001-M', 'HM-0856863001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'SC SOLANAS dress', 'STUDIO COLLECTION. Short, fitted dress in soft satin with an adjustable drawstring around the neckline and covered elastication at the shoulders to create a gathered effect. Horizontal, gathered seams with concealed elastication on the bodice to create a draped effect, and a concealed zip in one side. Unlined.', 49.99, '/images/catalog/0856863001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Turquoise', 'HM-0856863001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Turquoise', 'HM-0856863001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Turquoise', 'HM-0856863001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0594345001-S', 'HM-0594345001-M', 'HM-0594345001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'W Cornflower Derss EQ', 'Long-sleeved dress in a patterned weave with a frilled V-neck collar, buttons at the top, concealed zip in the side and a seam at the waist with a gently draped skirt. Unlined.', 49.99, '/images/catalog/0594345001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Purple', 'HM-0594345001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Purple', 'HM-0594345001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Purple', 'HM-0594345001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0653516001-S', 'HM-0653516001-M', 'HM-0653516001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'MET SIREN dress', 'Long dress in sequin-embroidered mesh with defined shoulders and a deep V-neck with draping and a decorative knot detail at the waist. Long sleeves with shoulder pads and a slit and sparkly-stone button at the cuffs. Heavily draping skirt with a slit at the front and slightly longer back that creates a train. Concealed zip in one side and an open back with a sparkly-stone button at the back of the neck. Trim in raw-edge sheer fabric at the neckline, cuffs and hem. Lined.', 49.99, '/images/catalog/0653516001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Silver', 'HM-0653516001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Silver', 'HM-0653516001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Silver', 'HM-0653516001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0812683006-S', 'HM-0812683006-M', 'HM-0812683006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Notting Hill', 'Long dress in an airy weave with a round, gathered neckline and small opening with a button at the back of the neck. Long, slightly wider raglan sleeves, smocking a the waist and a softly draping, gathered skirt. Unlined.', 49.99, '/images/catalog/0812683006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Red', 'HM-0812683006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Red', 'HM-0812683006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Red', 'HM-0812683006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0646148001-S', 'HM-0646148001-M', 'HM-0646148001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Section speed Madrid dress', 'Calf-length, off-the-shoulder dress in a crinkled weave with a sheen. Smocking at the top and short, wide sleeves. Unlined.', 49.99, '/images/catalog/0646148001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Red', 'HM-0646148001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Red', 'HM-0646148001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Red', 'HM-0646148001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0710108003-S', 'HM-0710108003-M', 'HM-0710108003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Cia', 'Maxi dress in softly draping satin in a narrow cut at the top with a V-shaped opening at the neckline and an elasticated drawstring waist. Lined bodice.', 49.99, '/images/catalog/0710108003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0710108003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0710108003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0710108003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0652747005-S', 'HM-0652747005-M', 'HM-0652747005-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Cleo', 'Short dress in woven fabric with an opening at the top and small stand-up collar with ties at the front. Long raglan sleeves, narrow cuffs, and a straight-cut hem. Unlined.', 49.99, '/images/catalog/0652747005.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0652747005-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0652747005-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0652747005-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0895376004-S', 'HM-0895376004-M', 'HM-0895376004-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Tiny dress', 'Long dress in airy chiffon. Deep V-neck with concealed hook-and-eye fasteners at the front and a yoke with elastication and gathers at the top and at the back. Long dolman sleeves and an asymmetric seam with a drawstring at the waist. Flared skirt with a high slit at the front. Slightly longer at the back. Lined.', 49.99, '/images/catalog/0895376004.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Yellow', 'HM-0895376004-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Yellow', 'HM-0895376004-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Yellow', 'HM-0895376004-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0614316002-S', 'HM-0614316002-M', 'HM-0614316002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Dress') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Dress';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Lovisa Wrap Dress', 'Knee-length dress in jersey crêpe with a wrapover, draped top, long sleeves and a seam at the waist with a detachable tie belt.', 49.99, '/images/catalog/0614316002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0614316002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0614316002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0614316002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0658298006-S', 'HM-0658298006-M', 'HM-0658298006-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Skirt Mini(1)', '5-pocket skirt in washed denim with a high waist, button fly and frayed, raw-edge hem.', 29.99, '/images/catalog/0658298006.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0658298006-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0658298006-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0658298006-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0766153003-S', 'HM-0766153003-M', 'HM-0766153003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Magnolia', 'Short, pleated skirt in a patterned weave with a high waist with covered elastication. Rounded hem that is shorter at the sides. Unlined.', 29.99, '/images/catalog/0766153003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Yellow', 'HM-0766153003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Yellow', 'HM-0766153003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Yellow', 'HM-0766153003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0606764001-S', 'HM-0606764001-M', 'HM-0606764001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Wine lunch shorts', 'High-waisted shorts in cotton seersucker with a zip fly and concealed hook-and-eye fastener. Detachable tie belt, patch front pockets and sewn-in turn-ups at the hems.', 29.99, '/images/catalog/0606764001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0606764001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0606764001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0606764001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0737636001-S', 'HM-0737636001-M', 'HM-0737636001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'CE Magic skirt OL', 'CONSCIOUS EXCLUSIVE. Calf-length skirt in airy, jacquard-weave Tencel™ lyocell with a pattern in glittery threads. High waist with a wide waistband, wide ties at one side, and a concealed zip in the side. Flounces at the top for volume and movement, a seam with a small frill trim lower down and a wide, gathered lower section. Chiffon lining made from recycled polyester.', 29.99, '/images/catalog/0737636001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Turquoise', 'HM-0737636001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Turquoise', 'HM-0737636001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Turquoise', 'HM-0737636001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0637274003-S', 'HM-0637274003-M', 'HM-0637274003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Bricka plisse', 'Knee-length, pleated skirt in an airy weave containing glittery threads with an elasticated waist. Satin lining.', 29.99, '/images/catalog/0637274003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Blue', 'HM-0637274003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Blue', 'HM-0637274003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Blue', 'HM-0637274003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0613836002-S', 'HM-0613836002-M', 'HM-0613836002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'W Sark skirt EQ', 'Satin skirt with an elasticated paper bag waist, tie belt and side pockets.', 29.99, '/images/catalog/0613836002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0613836002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0613836002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0613836002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0551231003-S', 'HM-0551231003-M', 'HM-0551231003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Kate skirt', 'Straight-cut, calf-length satin skirt with a concealed zip in one side. Unlined.', 29.99, '/images/catalog/0551231003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Pink', 'HM-0551231003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Pink', 'HM-0551231003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Pink', 'HM-0551231003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0876737002-S', 'HM-0876737002-M', 'HM-0876737002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Gloria skirt', 'Calf-length pleated skirt in an airy weave covered in sequins. High waist with visible elasticated ribbing, and soft draping. Lined in airy jersey.', 29.99, '/images/catalog/0876737002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Orange', 'HM-0876737002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Orange', 'HM-0876737002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Orange', 'HM-0876737002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0692035001-S', 'HM-0692035001-M', 'HM-0692035001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'LIV  SKIRT', 'Short skirt in a stretch jacquard knit with an elasticated waist. Lined.', 29.99, '/images/catalog/0692035001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Black', 'HM-0692035001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Black', 'HM-0692035001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Black', 'HM-0692035001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0849493001-S', 'HM-0849493001-M', 'HM-0849493001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Goji skirt', 'High-waisted, ankle-length, circular skirt in woven fabric. Wide, draped waistband with a wrapover front, and a concealed zip at the back. Unlined.', 29.99, '/images/catalog/0849493001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Off White', 'HM-0849493001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Off White', 'HM-0849493001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Off White', 'HM-0849493001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0697246001-S', 'HM-0697246001-M', 'HM-0697246001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'PE ARETHA LEATHER SKIRT', 'Knee-length skirt in soft leather with a concealed zip down the front that ends in a slit. Discreet side pockets. Lined.', 29.99, '/images/catalog/0697246001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Grey', 'HM-0697246001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Grey', 'HM-0697246001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Grey', 'HM-0697246001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0726167002-S', 'HM-0726167002-M', 'HM-0726167002-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'W LAURA SKIRT EQ', 'Short skirt in a soft weave made from a viscose blend with smocking and a frill trim at the top, and pockets in the side seams.', 29.99, '/images/catalog/0726167002.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Greenish Khaki', 'HM-0726167002-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Greenish Khaki', 'HM-0726167002-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Greenish Khaki', 'HM-0726167002-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0547818001-S', 'HM-0547818001-M', 'HM-0547818001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Action plissé v.5', 'Calf-length skirt in a pleated weave with an elasticated waist and raw-edge hem. Lined.', 29.99, '/images/catalog/0547818001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Light Blue', 'HM-0547818001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Light Blue', 'HM-0547818001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Light Blue', 'HM-0547818001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0853147001-S', 'HM-0853147001-M', 'HM-0853147001-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'ED East skirt', 'Knee-length skirt in ribbed jersey with a slight sheen. Elasticated waist and a short slit in one side.', 29.99, '/images/catalog/0853147001.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Dark Green', 'HM-0853147001-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Dark Green', 'HM-0853147001-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Dark Green', 'HM-0853147001-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ('HM-0887653003-S', 'HM-0887653003-M', 'HM-0887653003-L')) THEN
INSERT INTO public."Categories" (category_name) VALUES ('Women - Skirt') ON CONFLICT (category_name) DO NOTHING;
SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = 'Women - Skirt';
INSERT INTO public."Product" (category_id, name, description, price, image_url, active)
VALUES (category_key, 'Singapore', 'Calf-length skirt in woven fabric with buttons down the front. High waist with covered elastication at the back and pleats at the front for added width. Unlined.', 29.99, '/images/catalog/0887653003.jpg', true) RETURNING product_id INTO product_key;
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'S', 'Orange', 'HM-0887653003-S') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 8, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'M', 'Orange', 'HM-0887653003-M') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 12, 3);
INSERT INTO public."ProductVariant" (product_id, size, color, sku)
VALUES (product_key, 'L', 'Orange', 'HM-0887653003-L') RETURNING variant_id INTO variant_key;
INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)
VALUES (variant_key, 6, 3);
END IF;
END $catalog$;
COMMIT;
SELECT COUNT(DISTINCT product_id) AS imported_products, COUNT(*) AS imported_variants
FROM public."ProductVariant" WHERE sku LIKE 'HM-%';
