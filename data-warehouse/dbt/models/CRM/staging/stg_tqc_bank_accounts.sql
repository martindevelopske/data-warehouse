-- source: CRM.tq_crm.tqc_bank_accounts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_code') AS bact_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_name') AS bact_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_no') AS bact_account_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_bbr_code') AS bact_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_cell_nos') AS bact_cell_nos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_tel_nos') AS bact_tel_nos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_type') AS bact_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_default') AS bact_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_cur_code') AS bact_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_acc_code') AS bact_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_officer') AS bact_account_officer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_iban') AS bact_iban,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_status') AS bact_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_bvn_no') AS bact_bvn_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_wef_date') AS bact_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bact_wet_date') AS bact_wet_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bank_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
