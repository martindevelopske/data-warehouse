-- source: GIB.tq_gis.gin_quotat_slip_agn_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_sbcl_cls_code') AS qsac_sbcl_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_sbcl_scl_code') AS qsac_sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_pro_sht_desc') AS qsac_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_pro_code') AS qsac_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_quos_no') AS qsac_quos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_quos_code') AS qsac_quos_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_sbcl_cls_sht_desc') AS qsac_sbcl_cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_cls_type') AS qsac_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_clause') AS qsac_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_cls_editable') AS qsac_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_new') AS qsac_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_header') AS qsac_header,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_rownum') AS qsac_rownum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_product_appl') AS qsac_product_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsac_heading') AS qsac_heading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_qsp_code') AS qsac_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsac_qspa_code') AS qsac_qspa_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotat_slip_agn_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
