-- source: COP.tq_crm.tqc_memo_header_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDTLS_MEMH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMDTLS_MEMH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_memh_code')) AS memdtls_memh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDTLS_MEMDET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMDTLS_MEMDET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_memdet_code')) AS memdtls_memdet_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDTLS_DETAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MEMDTLS_DETAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'memdtls_detail')) AS memdtls_detail,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDTLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMDTLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_code')) AS memdtls_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_memo_header_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
