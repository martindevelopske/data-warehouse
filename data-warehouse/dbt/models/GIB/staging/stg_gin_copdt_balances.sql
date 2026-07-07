-- source: GIB.tq_gis.gin_copdt_balances  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_copdt_code') AS mtran_copdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_balance') AS mtran_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_alloc_amt') AS mtran_alloc_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_copdt_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
