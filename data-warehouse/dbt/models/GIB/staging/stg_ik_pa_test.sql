-- source: GIB.tq_gis.ik_pa_test  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'found')    AS found,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batno')     AS batno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnt')     AS agnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_pa_test'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
