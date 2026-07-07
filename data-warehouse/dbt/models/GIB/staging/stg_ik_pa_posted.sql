-- source: GIB.tq_gis.ik_pa_posted  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no') AS pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_old_policy_no') AS pol_old_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_status') AS pol_current_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcno')     AS cfcno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batchno') AS pol_batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_auth_date') AS pol_auth_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_pa_posted'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
