-- source: GIB.tq_gis.gin_ren_ipu_option_extens_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_code') AS oesipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipu_desc') AS oesipu_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipu_items') AS oesipu_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_limit') AS oesipu_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipu_risk_type') AS oesipu_risk_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_ipu_code') AS oesipu_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oesipu_done') AS oesipu_done,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_scl_code') AS oesipu_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_prp_code') AS oesipu_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_pol_batch_no') AS oesipu_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oesipu_oes_code') AS oesipu_oes_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_ipu_option_extens_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
