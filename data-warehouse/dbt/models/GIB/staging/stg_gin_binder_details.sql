-- source: GIB.tq_gis.gin_binder_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_bind_code') AS db_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_scl_code') AS db_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_max_limit') AS db_max_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_new_scl_code') AS db_new_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_min_prem_limit') AS db_min_prem_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_covt_code') AS db_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_code')   AS db_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'db_bo_code') AS db_bo_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_binder_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
