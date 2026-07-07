-- source: GIB.tq_gis.loading_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'per_code')  AS per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_sht_desc') AS per_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_desc') AS per_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_full_desc') AS per_full_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'loading_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
