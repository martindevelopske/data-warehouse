-- source: GIB.tq_gis.reinsfile_metadata  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'reinfileno') AS reinfileno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'filename') AS filename,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'reinsfile_metadata'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
