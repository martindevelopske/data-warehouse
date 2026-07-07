-- source: GIB.tq_gis.gin_mapped_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpol_code') AS mpol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpol_bind_code') AS mpol_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpol_gis_policy_no') AS mpol_gis_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpol_agnt_policy_no') AS mpol_agnt_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mapped_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
