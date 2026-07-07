-- source: GIB.tq_gis.gin_temp_legal_claims  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voucher_no') AS voucher_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpv_payment_desc') AS cpv_payment_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_legal_claims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
