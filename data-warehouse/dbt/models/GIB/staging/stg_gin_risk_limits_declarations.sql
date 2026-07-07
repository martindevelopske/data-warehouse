-- source: GIB.tq_gis.gin_risk_limits_declarations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rltdc_code') AS rltdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rltdc_rskdc_code') AS rltdc_rskdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rltdc_sect_code') AS rltdc_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rltdc_sect_sht_desc') AS rltdc_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rltdc_decl_amount') AS rltdc_decl_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_limits_declarations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
