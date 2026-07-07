-- source: GIB.tq_gis.gin_clm_doc_reqrd_submtd  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docrc_id')  AS docrc_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docrc_rdoc_id') AS docrc_rdoc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_cmb_claim_no') AS docrc_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_submited') AS docrc_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_date_s') AS docrc_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_ref_no') AS docrc_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_rmrk') AS docrc_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_user_receivd') AS docrc_user_receivd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docrc_docr_id') AS docrc_docr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docrc_clmt_code') AS docrc_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docrc_prepared_by') AS docrc_prepared_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_doc_reqrd_submtd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
