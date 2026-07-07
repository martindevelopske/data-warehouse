-- source: GIB.tq_gis.gin_subcl_clausesx  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbcl_cls_code') AS sbcl_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_sht_desc') AS sbcl_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbcl_scl_code') AS sbcl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbcl_cls_mandatory') AS sbcl_cls_mandatory,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_clausesx'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
