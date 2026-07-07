-- source: GIB.tq_gis.gin_uploaded_dms_documents  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udd_code')  AS udd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_doc_id') AS udd_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_date') AS udd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_trans_no') AS udd_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udd_ed_code') AS udd_ed_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udd_pol_batch_no') AS udd_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_pol_policy_no') AS udd_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_claim_no') AS udd_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udd_clnt_code') AS udd_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udd_uploaded_by') AS udd_uploaded_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_uploaded_dms_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
