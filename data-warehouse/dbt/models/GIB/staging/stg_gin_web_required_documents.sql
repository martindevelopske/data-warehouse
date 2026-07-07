-- source: GIB.tq_gis.gin_web_required_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_code') AS rdoc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_sht_desc') AS rdoc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_desc') AS roc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_mandatory') AS roc_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'roc_scl_code') AS roc_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_transtype') AS roc_transtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_risk_doc') AS roc_risk_doc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'roc_covt_code') AS roc_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_clnt_type') AS roc_clnt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_required_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
