-- source: GIB.tq_gis.gin_causations_drp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cas_code')  AS cas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cas_sht_desc') AS cas_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cas_desc') AS cas_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_causations_drp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
