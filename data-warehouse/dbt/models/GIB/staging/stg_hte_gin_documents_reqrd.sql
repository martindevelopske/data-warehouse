-- source: GIB.tq_gis.hte_gin_documents_reqrd  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_clp_code') AS docr_clp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_id')   AS docr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_mandtry') AS docr_mandtry,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_cert_doc') AS docr_cert_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_level') AS docr_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_documents_reqrd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
