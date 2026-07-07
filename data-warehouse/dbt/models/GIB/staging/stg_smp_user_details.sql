-- source: GIB.tq_gis.smp_user_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'machine')  AS machine,
  JSONExtractString(if(op = 'd', before_data, after_data), 'logged_at') AS logged_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_user_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
