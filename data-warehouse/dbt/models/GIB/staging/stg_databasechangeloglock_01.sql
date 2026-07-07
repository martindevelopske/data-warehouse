-- source: GIB.tq_gis.databasechangeloglock_01  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'locked')    AS locked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lockgranted') AS lockgranted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lockedby') AS lockedby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'databasechangeloglock_01'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
