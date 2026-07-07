-- source: GIB.tq_gis.gin_catastrophes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cat_code')  AS cat_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cat_sht_desc') AS cat_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cat_desc') AS cat_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cat_cause') AS cat_cause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cat_date') AS cat_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cat_location') AS cat_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_catastrophes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
