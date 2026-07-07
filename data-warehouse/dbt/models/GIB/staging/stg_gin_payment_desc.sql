-- source: GIB.tq_gis.gin_payment_desc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pds_code')  AS pds_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pds_sht_desc') AS pds_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pds_desc') AS pds_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pds_applicable_level') AS pds_applicable_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_payment_desc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
