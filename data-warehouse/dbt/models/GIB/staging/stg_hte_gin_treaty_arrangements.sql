-- source: GIB.tq_gis.hte_gin_treaty_arrangements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ta_code')   AS ta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ta_cur_code') AS ta_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ta_cur_symbol') AS ta_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ta_desc')  AS ta_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ta_sht_desc') AS ta_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ta_type')  AS ta_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_treaty_arrangements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
