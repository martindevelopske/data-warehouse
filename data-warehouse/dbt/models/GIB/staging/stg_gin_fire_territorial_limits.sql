-- source: GIB.tq_gis.gin_fire_territorial_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ftl_code')  AS ftl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ftl_ipu_code') AS ftl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ftl_territ_limits') AS ftl_territ_limits,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ftl_qr_code') AS ftl_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ftl_qsr_code') AS ftl_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_territorial_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
