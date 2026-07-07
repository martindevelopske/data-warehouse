-- source: GIB.tq_gis.gin_memo_header_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_memh_code') AS memdtls_memh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_memdet_code') AS memdtls_memdet_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'memdtls_detail') AS memdtls_detail,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdtls_code') AS memdtls_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_memo_header_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
