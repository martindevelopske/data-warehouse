-- source: GIB.tq_gis.gin_ri_subcl_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_code') AS rscp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_scl_code') AS rscp_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_sspr_code') AS rscp_sspr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_per_code') AS rscp_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rscp_wef') AS rscp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rscp_wet') AS rscp_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_xas_code') AS rscp_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rscp_xta_code') AS rscp_xta_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ri_subcl_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
