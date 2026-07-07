-- source: GIB.tq_gis.new_policies_new  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_policy_no') AS old_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_policy_no') AS new_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renamed')  AS renamed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'serialno')  AS serialno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'codeno')    AS codeno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestmp') AS timestmp,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_policies_new'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
