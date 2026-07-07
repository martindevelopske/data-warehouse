-- source: GIB.tq_gis.gin_clm_memo_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmdtls_clmemh_code') AS cmdtls_clmemh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmdtls_memdet_code') AS cmdtls_memdet_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmdtls_detail') AS cmdtls_detail,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_memo_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
