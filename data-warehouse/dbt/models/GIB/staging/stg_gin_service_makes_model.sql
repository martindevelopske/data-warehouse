-- source: GIB.tq_gis.gin_service_makes_model  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'smm_code')  AS smm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'smm_rs_code') AS smm_rs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'smm_vmod_code') AS smm_vmod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_service_makes_model'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
