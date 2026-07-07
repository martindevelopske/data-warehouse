-- source: GIB.tq_gis.tex_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pro_code')  AS pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_post_txn_to_regulator') AS pro_post_txn_to_regulator,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_sht_desc') AS pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_desc') AS pro_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_regulator_sch_code') AS pro_regulator_sch_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
