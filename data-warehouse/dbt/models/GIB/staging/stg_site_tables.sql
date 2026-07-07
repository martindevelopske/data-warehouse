-- source: GIB.tq_gis.site_tables  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'table_name') AS table_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'site_tables'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
