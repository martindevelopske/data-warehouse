-- source: GIB.tq_gis.shedlock  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lock_until') AS lock_until,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locked_at') AS locked_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locked_by') AS locked_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'shedlock'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
