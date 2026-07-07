-- source: GIB.tq_gis.gin_web_carts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_code') AS wct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wct_clnt_code') AS wct_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_status') AS wct_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wct_amt')   AS wct_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_curr') AS wct_curr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_date') AS wct_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_type') AS wct_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_email') AS wct_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wct_name') AS wct_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wct_agnt_code') AS wct_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_carts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
