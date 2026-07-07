-- source: GIB.tq_gis.hte_gin_model_color  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'modc_code') AS modc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'modc_vmod_code') AS modc_vmod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'modc_version') AS modc_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modc_desc') AS modc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modc_main_color') AS modc_main_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modc_sht_desc') AS modc_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_model_color'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
