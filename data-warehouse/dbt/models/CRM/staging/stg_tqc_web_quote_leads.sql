-- source: CRM.tq_crm.tqc_web_quote_leads  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_code')  AS wql_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wql_full_names') AS wql_full_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wql_email_address') AS wql_email_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_cou_id') AS wql_cou_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wql_mobile_number') AS wql_mobile_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_quot_code') AS wql_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_quote_leads'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
