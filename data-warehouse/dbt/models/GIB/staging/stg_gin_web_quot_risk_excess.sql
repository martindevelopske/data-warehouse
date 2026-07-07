-- source: GIB.tq_gis.gin_web_quot_risk_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wqre_excesses') AS wqre_excesses,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wqre_code') AS wqre_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wqre_pro_code') AS wqre_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_quot_risk_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
