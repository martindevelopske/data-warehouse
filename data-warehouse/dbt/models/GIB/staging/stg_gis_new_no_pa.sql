-- source: GIB.tq_gis.gis_new_no_pa  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_new') AS policy_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_prev') AS policy_prev,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_new_no_pa'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
