-- source: GIB.tq_gis.accsincredittoallocate  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crclntcode') AS crclntcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crclntype') AS crclntype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crbal')     AS crbal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'accsincredittoallocate'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
