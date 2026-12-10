-- =====================================================================
-- Apply Sage Studio Product Offers & Discounts
--   * Soapstone decor (RABERA BY SAGE): 15% OFF
--   * Pillows (SANAA BY SAGE): 20% OFF (Cover & Insert and Cover only)
--   * Accent chairs & remaining Sage Select items: 15% OFF
-- Updates catalogue_products so create_pending_order() calculates the
-- exact new discounted checkout prices on the server.
-- =====================================================================

begin;

alter table public.catalogue_products
  add column if not exists original_price_ksh numeric(12,2),
  add column if not exists original_cover_only_price_ksh numeric(12,2),
  add column if not exists discount_percent numeric(5,2);

-- 1. Accent chairs (15% OFF)
update public.catalogue_products set original_price_ksh = 73080, price_ksh = 62118, custom_price_usd = 480, discount_percent = 15 where product_id = 'ss-kiv-001';
update public.catalogue_products set original_price_ksh = 54500, price_ksh = 46325, custom_price_usd = 359, discount_percent = 15 where product_id = 'ss-kay-001';
update public.catalogue_products set original_price_ksh = 37600, price_ksh = 31960, custom_price_usd = 247, discount_percent = 15 where product_id = 'ss-ima-023';
update public.catalogue_products set original_price_ksh = 15600, price_ksh = 13260, custom_price_usd = 103, discount_percent = 15 where product_id = 'ss-ash-001';
update public.catalogue_products set original_price_ksh = 21300, price_ksh = 18105, custom_price_usd = 140, discount_percent = 15 where product_id = 'ss-boi-020';
update public.catalogue_products set original_price_ksh = 60320, price_ksh = 51272, custom_price_usd = 396, discount_percent = 15 where product_id = 'ss-zol-020';

-- 2. Pillows - SANAA BY SAGE (20% OFF Cover & Insert and Cover only)
update public.catalogue_products set original_price_ksh = 2650, price_ksh = 2120, custom_price_usd = 16, original_cover_only_price_ksh = 2200, cover_only_price_ksh = 1760, cover_only_price_usd = 14, discount_percent = 20, price_label = '2,120 (Cover & Insert) | 1,760 (Cover only)', price_usd_label = '16 (Cover & Insert) | 14 (Cover only)' where product_id in ('ss-sel-001','ss-sel-002','ss-sel-008','ss-sel-009','ss-sel-010','ss-sel-015');
update public.catalogue_products set original_price_ksh = 3000, price_ksh = 2400, custom_price_usd = 18, original_cover_only_price_ksh = 2300, cover_only_price_ksh = 1840, cover_only_price_usd = 14, discount_percent = 20, price_label = '2,400 (Cover & Insert) | 1,840 (Cover only)', price_usd_label = '18 (Cover & Insert) | 14 (Cover only)' where product_id in ('ss-sel-003','ss-sel-004');
update public.catalogue_products set original_price_ksh = 2300, price_ksh = 1840, custom_price_usd = 14, original_cover_only_price_ksh = 1850, cover_only_price_ksh = 1480, cover_only_price_usd = 11, discount_percent = 20, price_label = '1,840 (Cover & Insert) | 1,480 (Cover only)', price_usd_label = '14 (Cover & Insert) | 11 (Cover only)' where product_id = 'ss-sel-005';
update public.catalogue_products set original_price_ksh = 2900, price_ksh = 2320, custom_price_usd = 18, original_cover_only_price_ksh = 2200, cover_only_price_ksh = 1760, cover_only_price_usd = 14, discount_percent = 20, price_label = '2,320 (Cover & Insert) | 1,760 (Cover only)', price_usd_label = '18 (Cover & Insert) | 14 (Cover only)' where product_id in ('ss-sel-006','ss-sel-007','ss-sel-012');
update public.catalogue_products set original_price_ksh = 1800, price_ksh = 1440, custom_price_usd = 11, original_cover_only_price_ksh = 1450, cover_only_price_ksh = 1160, cover_only_price_usd = 9, discount_percent = 20, price_label = '1,440 (Cover & Insert) | 1,160 (Cover only)', price_usd_label = '11 (Cover & Insert) | 9 (Cover only)' where product_id = 'ss-sel-011';
update public.catalogue_products set original_price_ksh = 3300, price_ksh = 2640, custom_price_usd = 20, original_cover_only_price_ksh = 2600, cover_only_price_ksh = 2080, cover_only_price_usd = 16, discount_percent = 20, price_label = '2,640 (Cover & Insert) | 2,080 (Cover only)', price_usd_label = '20 (Cover & Insert) | 16 (Cover only)' where product_id in ('ss-sel-013','ss-sel-016');
update public.catalogue_products set original_price_ksh = 2800, price_ksh = 2240, custom_price_usd = 17, original_cover_only_price_ksh = 2100, cover_only_price_ksh = 1680, cover_only_price_usd = 13, discount_percent = 20, price_label = '2,240 (Cover & Insert) | 1,680 (Cover only)', price_usd_label = '17 (Cover & Insert) | 13 (Cover only)' where product_id = 'ss-sel-014';

-- 3. Soapstone decor - RABERA BY SAGE (15% OFF)
update public.catalogue_products set original_price_ksh = 8000, price_ksh = 6800, custom_price_usd = 52, discount_percent = 15, price_label = '6,800' where product_id = 'ss-sel-017';
update public.catalogue_products set original_price_ksh = 250,  price_ksh = 213,  custom_price_usd = 2,  discount_percent = 15, price_label = '213' where product_id = 'ss-sel-018';
update public.catalogue_products set original_price_ksh = 5000, price_ksh = 4250, custom_price_usd = 33, discount_percent = 15, price_label = '4,250' where product_id = 'ss-sel-019';
update public.catalogue_products set original_price_ksh = 7000, price_ksh = 5950, custom_price_usd = 46, discount_percent = 15, price_label = '5,950' where product_id in ('ss-sel-020','ss-sel-021');
update public.catalogue_products set original_price_ksh = 4500, price_ksh = 3825, custom_price_usd = 29, discount_percent = 15, price_label = '3,825' where product_id = 'ss-sel-022';
update public.catalogue_products set original_price_ksh = 4000, price_ksh = 3400, custom_price_usd = 26, discount_percent = 15, price_label = '3,400' where product_id = 'ss-sel-023';
update public.catalogue_products set original_price_ksh = 2000, price_ksh = 1700, custom_price_usd = 13, discount_percent = 15, price_label = '1,700' where product_id = 'ss-sel-024';

-- 4. Remaining Sage Select items (15% OFF)
update public.catalogue_products set original_price_ksh = 4800,  price_ksh = 4080,  custom_price_usd = 31,  discount_percent = 15, price_label = '4,080' where product_id = 'ss-sel-025';
update public.catalogue_products set original_price_ksh = 27087, price_ksh = 23024, custom_price_usd = 177, discount_percent = 15, price_label = '23,024' where product_id = 'ss-sel-026';
update public.catalogue_products set original_price_ksh = 15425, price_ksh = 13111, custom_price_usd = 101, discount_percent = 15, price_label = '13,111' where product_id in ('ss-sel-027','ss-sel-028','ss-sel-029');

commit;
