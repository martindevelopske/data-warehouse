-- source: GIB.tq_gis.gin_risk_relations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'relr_code') AS relr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'relr_sht_desc') AS relr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'relr_desc') AS relr_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'relr_ta_code') AS relr_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'relr_ta_sht_desc') AS relr_ta_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_relations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
