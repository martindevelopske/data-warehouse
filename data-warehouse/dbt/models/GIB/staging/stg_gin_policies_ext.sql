-- source: GIB.tq_gis.gin_policies_ext  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_col_policy_no') AS pol_col_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_col_batch_no') AS pol_col_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_col_desc') AS pol_col_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_col_value') AS pol_col_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_col_code') AS pol_col_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_col_status') AS pol_col_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policies_ext'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
