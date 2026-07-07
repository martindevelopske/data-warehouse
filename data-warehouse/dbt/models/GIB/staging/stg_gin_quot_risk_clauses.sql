-- source: GIB.tq_gis.gin_quot_risk_clauses  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_cls_code') AS qrc_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_cls_sht_desc') AS qrc_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_quot_code') AS qrc_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrc_qr_code') AS qrc_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_clause') AS qrc_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_cls_editable') AS qrc_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_cls_type') AS qrc_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrc_cls_heading') AS qrc_cls_heading,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_quot_risk_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
