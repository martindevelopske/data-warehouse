-- source: GIB.tq_gis.hte_gin_pro_additional_benefits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pab_code')  AS pab_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pab_cover_limit') AS pab_cover_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pab_pro_code') AS pab_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pab_desc') AS pab_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pab_limit_of_cover') AS pab_limit_of_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pab_pro_sht_desc') AS pab_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pab_sht_desc') AS pab_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_pro_additional_benefits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
