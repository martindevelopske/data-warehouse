-- source: GIB.tq_gis.gin_ipuh_option_extensions_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_code') AS oesipuh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipuh_desc') AS oesipuh_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipuh_items') AS oesipuh_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_limit') AS oesipuh_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipuh_risk_type') AS oesipuh_risk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipuh_done') AS oesipuh_done,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_scl_code') AS oesipuh_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_prp_code') AS oesipuh_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_pol_batch_no') AS oesipuh_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_oes_code') AS oesipuh_oes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipuh_ipu_code') AS oesipuh_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ipuh_option_extensions_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
