-- source: GIB.tq_gis.gin_epa_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epl_code')  AS epl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epl_benefit') AS epl_benefit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epl_bind_code') AS epl_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epl_binder_desc') AS epl_binder_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epl_option') AS epl_option,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epl_covt_code') AS epl_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epl_limit') AS epl_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_epa_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
