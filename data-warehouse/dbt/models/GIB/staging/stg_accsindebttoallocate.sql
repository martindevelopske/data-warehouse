-- source: GIB.tq_gis.accsindebttoallocate  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drclntcode') AS drclntcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drclntype') AS drclntype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drbal')     AS drbal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'accsindebttoallocate'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
