-- source: GIB.tq_gis.gin_busin_money_b_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_code') AS bmsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_ipu_code') AS bmsb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsb_make') AS bmsb_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsb_safe_method') AS bmsb_safe_method,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_year_make') AS bmsb_year_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsb_size') AS bmsb_size,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsb_weight') AS bmsb_weight,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_itemno') AS bmsb_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_qr_code') AS bmsb_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsb_qsr_code') AS bmsb_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_money_b_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
