-- source: GIB.tq_gis.tqc_shedlock  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'shedlock_id') AS shedlock_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lock_untill') AS lock_untill,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locked_at') AS locked_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locked_by') AS locked_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_shedlock'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
