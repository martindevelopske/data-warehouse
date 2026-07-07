-- source: GIB.tq_gis.gin_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'per_code')  AS per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_sht_desc') AS per_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_desc') AS per_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_full_desc') AS per_full_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_payment_type') AS per_payment_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_wet')  AS per_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_wef')  AS per_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_peril_type') AS per_peril_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'per_type') AS per_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
