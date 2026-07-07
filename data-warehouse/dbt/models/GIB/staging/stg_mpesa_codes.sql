-- source: GIB.tq_gis.mpesa_codes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpesa_codes') AS mpesa_codes,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_codes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
