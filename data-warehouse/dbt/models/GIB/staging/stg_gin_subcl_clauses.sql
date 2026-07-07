-- source: GIB.tq_gis.gin_subcl_clauses  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbcl_cls_code') AS sbcl_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_sht_desc') AS sbcl_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbcl_scl_code') AS sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_mandatory') AS sbcl_cls_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_lien_clause') AS sbcl_cls_lien_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_quot_cls_mandatory') AS sbcl_quot_cls_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_version') AS sbcl_cls_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_item_no') AS sbcl_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_resc_clause') AS sbcl_cls_resc_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_exp_clause') AS sbcl_cls_exp_clause,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_subcl_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
