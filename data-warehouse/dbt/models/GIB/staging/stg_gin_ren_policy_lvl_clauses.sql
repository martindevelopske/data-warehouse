-- source: GIB.tq_gis.gin_ren_policy_lvl_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_sbcl_cls_code') AS plcl_sbcl_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_sbcl_scl_code') AS plcl_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_pro_sht_desc') AS plcl_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_pro_code') AS plcl_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_pol_policy_no') AS plcl_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_pol_ren_endos_no') AS plcl_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_pol_batch_no') AS plcl_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_sbcl_cls_sht_desc') AS plcl_sbcl_cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_cls_type') AS plcl_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_clause') AS plcl_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_cls_editable') AS plcl_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_new') AS plcl_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_heading') AS plcl_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_product_appl') AS plcl_product_appl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_rownum') AS plcl_rownum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_header') AS plcl_header,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcl_item_no') AS plcl_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_policy_lvl_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
