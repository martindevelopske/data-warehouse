-- source: GIB.tq_gis.gin_busin_glass_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgls_code') AS bgls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgls_ipu_code') AS bgls_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgls_item') AS bgls_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgls_limit_amt') AS bgls_limit_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgls_item_no') AS bgls_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgls_qr_code') AS bgls_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgls_qsr_code') AS bgls_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_glass_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
