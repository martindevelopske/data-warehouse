-- source: GIB.tq_gis.gin_policy_clauses  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pocl_sbcl_cls_code') AS pocl_sbcl_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_cls_sht_desc') AS pocl_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pocl_sbcl_scl_code') AS pocl_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_pol_policy_no') AS pocl_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_pol_ren_endos_no') AS pocl_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pocl_pol_batch_no') AS pocl_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pocl_ipu_code') AS pocl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcl_cls_type') AS plcl_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_clause') AS pocl_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_cls_editable') AS pocl_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_new') AS pocl_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_heading') AS pocl_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_mandatory') AS pocl_mandatory,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_policy_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
