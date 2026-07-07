-- source: GIB.tq_gis.gin_vehicle_model  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_code') AS vmod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_vmk_code') AS vmod_vmk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_name') AS vmod_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_body_type') AS vmod_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_model_type') AS vmod_model_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_year') AS vmod_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_rare_model') AS vmod_rare_model,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_mc_code') AS vmod_mc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_body_code') AS vmod_body_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_web_show') AS vmod_web_show,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmod_version') AS vmod_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmod_org_code') AS vmod_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_vehicle_model'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
