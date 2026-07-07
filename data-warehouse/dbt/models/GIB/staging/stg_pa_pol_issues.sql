-- source: GIB.tq_gis.pa_pol_issues  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno_new') AS polno_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'problem')  AS problem,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_pol_issues'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
