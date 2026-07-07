-- source: GIB.tq_gis.gin_conso_consultant_fee_setup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_code') AS ccfs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_trnt_code') AS ccfs_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_ccfs_rate') AS ccfs_ccfs_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_wef') AS ccfs_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_wet') AS ccfs_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_scl_code') AS ccfs_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_act_code') AS ccfs_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_bind_code') AS ccfs_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_rate_desc') AS ccfs_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_division_factor') AS ccfs_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_rate_type') AS ccfs_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_range_from') AS ccfs_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_range_to') AS ccfs_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccfs_application_lvl') AS ccfs_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccfs_gsp_code') AS ccfs_gsp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_conso_consultant_fee_setup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
