-- source: GIB.tq_gis.hte_gin_parameters  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_code') AS param_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_org_code') AS param_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_version') AS param_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_desc') AS param_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_name') AS param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_status') AS param_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_value') AS param_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_parameters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
