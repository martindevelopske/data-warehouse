-- source: GIB.tq_gis.gin_quot_clauses  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_cls_code') AS qc_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_cls_sht_desc') AS qc_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_pro_code') AS qc_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_quot_code') AS qc_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_quot_no') AS qc_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_quot_revision_no') AS qc_quot_revision_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_qp_code') AS qc_qp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_clause') AS qc_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_cls_editable') AS qc_cls_editable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qc_sbcl_scl_code') AS qc_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_cls_type') AS qc_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_cls_type') AS qrc_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qc_cls_heading') AS qc_cls_heading,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_quot_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
