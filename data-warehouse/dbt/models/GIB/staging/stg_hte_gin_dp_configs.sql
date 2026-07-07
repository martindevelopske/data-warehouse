-- source: GIB.tq_gis.hte_gin_dp_configs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dpc_code')  AS dpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dpc_organization_code') AS dpc_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dpc_version') AS dpc_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dpc_description') AS dpc_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dpc_name') AS dpc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dpc_platform') AS dpc_platform,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dpc_value') AS dpc_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dpc_visible') AS dpc_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_dp_configs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
