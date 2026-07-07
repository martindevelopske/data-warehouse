-- source: GIB.tq_gis.gin_dependant_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_code')  AS dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_sht_desc') AS dep_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_name') AS dep_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dependant_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
