-- source: GIB.tq_gis.pmu_clmno_to_newc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldclmno') AS oldclmno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newclmno') AS newclmno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_clmno_to_newc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
