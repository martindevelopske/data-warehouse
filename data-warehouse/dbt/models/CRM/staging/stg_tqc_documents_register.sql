-- source: CRM.tq_crm.tqc_documents_register  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_id')   AS docr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_name') AS docr_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_url') AS docr_doc_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_author') AS docr_doc_author,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_desc') AS docr_doc_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_clnt_code') AS docr_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_pol_policy_no') AS docr_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_claim_no') AS docr_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_quot_code') AS docr_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_level') AS docr_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_sys_code') AS docr_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_pol_batch_no') AS docr_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_date_created') AS docr_date_created,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_agn_code') AS docr_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatched') AS docr_dispatched,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatch_dt') AS docr_dispatch_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatchable') AS docr_dispatchable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_documents_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
