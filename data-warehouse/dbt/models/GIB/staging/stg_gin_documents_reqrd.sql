-- source: GIB.tq_gis.gin_documents_reqrd  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_id')   AS docr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_clp_code') AS docr_clp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_sht_desc') AS docr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_desc') AS docr_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_level') AS docr_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_wef') AS docr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_wet') AS docr_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_mandtry') AS docr_mandtry,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_cert_doc') AS docr_cert_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_scl_code') AS docr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_lop_doc') AS docr_lop_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_c_auth_doc') AS docr_c_auth_doc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_documents_reqrd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
