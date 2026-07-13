-- source: GIB.tq_gis.log_mining_flush  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'last_scn')  AS last_scn,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'log_mining_flush'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
