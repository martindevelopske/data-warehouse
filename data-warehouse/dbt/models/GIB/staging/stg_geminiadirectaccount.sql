-- source: GIB.tq_gis.geminiadirectaccount  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqagentcode') AS tqagentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencyname') AS agencyname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqclientcode') AS tqclientcode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiadirectaccount'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
