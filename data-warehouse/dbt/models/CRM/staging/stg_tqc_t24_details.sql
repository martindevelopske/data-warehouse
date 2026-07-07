-- source: CRM.tq_crm.tqc_t24_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdls_code') AS tdls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_url') AS tdls_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_new_details') AS tdls_new_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_company_id') AS tdls_company_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_username') AS tdls_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_password') AS tdls_password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_default_search_column') AS tdls_default_search_column,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqls_status') AS tqls_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_soap_data') AS tdls_soap_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_corp_soap_request') AS tdls_corp_soap_request,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_search_column2') AS tdls_search_column2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_t24_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
