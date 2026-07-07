-- source: GIB.tq_gis.gin_quotation_slip_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_sbcl_cls_code') AS qsc_sbcl_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_sbcl_scl_code') AS qsc_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_pro_sht_desc') AS qsc_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_pro_code') AS qsc_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_quos_no') AS qsc_quos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_quos_code') AS qsc_quos_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_sbcl_cls_sht_desc') AS qsc_sbcl_cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_cls_type') AS qsc_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_clause') AS qsc_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_cls_editable') AS qsc_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_new')  AS qsc_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_header') AS qsc_header,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_rownum') AS qsc_rownum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_product_appl') AS qsc_product_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_heading') AS qsc_heading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_qsp_code') AS qsc_qsp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
