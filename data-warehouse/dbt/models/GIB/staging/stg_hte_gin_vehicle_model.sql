-- source: GIB.tq_gis.hte_gin_vehicle_model  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_code') AS vmod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_org_code') AS vmod_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_vmk_code') AS vmod_vmk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_year') AS vmod_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_version') AS vmod_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_body_type') AS vmod_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_model_type') AS vmod_model_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_name') AS vmod_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_vehicle_model'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
