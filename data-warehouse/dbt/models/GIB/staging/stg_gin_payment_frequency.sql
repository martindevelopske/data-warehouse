-- source: GIB.tq_gis.gin_payment_frequency  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpf_code')  AS qpf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpf_name') AS qpf_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpf_value') AS qpf_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_payment_frequency'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
