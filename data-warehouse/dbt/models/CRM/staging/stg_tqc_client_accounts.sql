-- source: CRM.tq_crm.tqc_client_accounts  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_code') AS clna_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name') AS clna_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_clnt_code') AS clna_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_created_by') AS clna_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_date_created') AS clna_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status') AS clna_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks') AS clna_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef') AS clna_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet') AS clna_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code') AS clna_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_title') AS clna_cnt_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_smsno') AS clna_cnt_smsno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_name') AS clna_cnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_email') AS clna_cnt_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc') AS clna_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_modified_by') AS clna_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_modified_date') AS clna_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_client_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
