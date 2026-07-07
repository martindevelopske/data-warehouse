-- source: GIB.tq_gis.gin_ipub_option_extensions_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_code') AS oesipub_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipub_desc') AS oesipub_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipub_items') AS oesipub_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_limit') AS oesipub_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipub_risk_type') AS oesipub_risk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipub_done') AS oesipub_done,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_scl_code') AS oesipub_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_prp_code') AS oesipub_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_pol_batch_no') AS oesipub_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_oes_code') AS oesipub_oes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipub_ipu_code') AS oesipub_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ipub_option_extensions_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
