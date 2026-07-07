-- source: CRM.tq_crm.tqc_client_accounts_audit  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnaa_code') AS clnaa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_code') AS clna_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc_old') AS clna_sht_desc_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc_new') AS clna_sht_desc_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name_old') AS clna_name_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name_new') AS clna_name_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status_old') AS clna_status_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status_new') AS clna_status_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks_old') AS clna_remarks_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks_new') AS clna_remarks_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef_old') AS clna_wef_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef_new') AS clna_wef_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet_old') AS clna_wet_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet_new') AS clna_wet_new,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code_old') AS clna_div_code_old,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code_new') AS clna_div_code_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation') AS clnaa_operation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation_date') AS clnaa_operation_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation_done_by') AS clnaa_operation_done_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_accounts_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
