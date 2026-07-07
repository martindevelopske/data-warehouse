-- source: GIB.tq_gis.gin_consultant_fee_setup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_code')  AS cfs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_trnt_code') AS cfs_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_cfs_rate') AS cfs_cfs_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_wef')  AS cfs_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_wet')  AS cfs_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_scl_code') AS cfs_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_act_code') AS cfs_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_tl_lvl_code') AS cfs_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_rate_desc') AS cfs_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_division_factor') AS cfs_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_rate_type') AS cfs_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_range_from') AS cfs_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_range_to') AS cfs_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfs_application_lvl') AS cfs_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfs_bind_code') AS cfs_bind_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_consultant_fee_setup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
