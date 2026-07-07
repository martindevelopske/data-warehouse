-- source: GIB.tq_gis.temp_client  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientname') AS clientname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'num')       AS num,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_client'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
