-- source: GIB.tq_gis.gin_product_promotions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpr_code') AS prpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpr_pro_code') AS prpr_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpr_binder_code') AS prpr_binder_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_promo_name') AS prpr_promo_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_wef') AS prpr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_wet') AS prpr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpr_pro_prerequisite') AS prpr_pro_prerequisite,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_accomodation') AS prpr_accomodation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpr_minimum_premium') AS prpr_minimum_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_promo_details') AS prpr_promo_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpr_picture') AS prpr_picture,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_product_promotions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
