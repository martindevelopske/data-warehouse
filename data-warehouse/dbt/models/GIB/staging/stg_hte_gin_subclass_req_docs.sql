-- source: GIB.tq_gis.hte_gin_subclass_req_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclrd_code') AS sclrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclrd_rdoc_id') AS sclrd_rdoc_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclrd_scl_code') AS sclrd_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclrd_sspr_code') AS sclrd_sspr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclrd_wef') AS sclrd_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclrd_wet') AS sclrd_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclrd_mandtry') AS sclrd_mandtry,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_subclass_req_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
