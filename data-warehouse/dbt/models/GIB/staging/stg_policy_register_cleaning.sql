-- source: GIB.tq_gis.policy_register_cleaning  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no') AS pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'policy_register_cleaning'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
