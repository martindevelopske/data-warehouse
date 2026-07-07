-- source: GIB.tq_gis.tex_ren_policy_lvl_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_sbcl_cls_code') AS plcl_sbcl_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_sbcl_scl_code') AS plcl_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_clause') AS plcl_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_sbcl_cls_sht_desc') AS plcl_sbcl_cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_cls_type') AS plcl_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_header') AS plcl_header,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_pol_batch_no') AS plcl_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_ren_policy_lvl_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
