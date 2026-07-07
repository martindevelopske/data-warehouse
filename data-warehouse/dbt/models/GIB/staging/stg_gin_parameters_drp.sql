-- source: GIB.tq_gis.gin_parameters_drp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_code') AS param_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_name') AS param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_value') AS param_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_status') AS param_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_desc') AS param_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_parameters_drp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
