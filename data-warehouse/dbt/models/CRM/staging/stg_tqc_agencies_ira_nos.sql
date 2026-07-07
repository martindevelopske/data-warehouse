-- source: CRM.tq_crm.tqc_agencies_ira_nos  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_brn_name') AS ain_brn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_sht_desc') AS ain_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_name') AS ain_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_current_reg_code') AS ain_current_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_account_mngr') AS ain_account_mngr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_new_reg_code') AS ain_new_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ain_acc_mngr_agn_code') AS ain_acc_mngr_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agencies_ira_nos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
