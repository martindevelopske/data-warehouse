-- source: GIB.tq_gis.gin_blacklist_type  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'blt_code')  AS blt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_sht_desc') AS blt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blty_type') AS blty_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_blacklist_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
