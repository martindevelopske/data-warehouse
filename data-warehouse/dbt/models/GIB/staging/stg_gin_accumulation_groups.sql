-- source: GIB.tq_gis.gin_accumulation_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sza_code')  AS sza_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sza_sht_desc') AS sza_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sza_desc') AS sza_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sza_per_zone') AS sza_per_zone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sza_per_prod_scl') AS sza_per_prod_scl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accumulation_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
