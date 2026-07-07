-- source: GIB.tq_gis.gin_web_travel_sect_group  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsg_code')  AS tsg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsg_title') AS tsg_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_travel_sect_group'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
