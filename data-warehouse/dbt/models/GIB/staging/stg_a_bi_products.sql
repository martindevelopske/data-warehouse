-- source: GIB.tq_gis.a_bi_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prg_code')  AS prg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pro_sht_desc') AS pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pro_code')  AS pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_descn') AS prg_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_type') AS prg_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_desc') AS pro_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'a_bi_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
