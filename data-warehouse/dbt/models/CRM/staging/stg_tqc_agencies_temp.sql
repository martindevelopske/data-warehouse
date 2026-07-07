-- source: CRM.tq_crm.tqc_agencies_temp  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code') AS agnl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no') AS agnl_agn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_account_type') AS agnl_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_name') AS agnl_agn_acc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_physical_address') AS agnl_agn_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_postal_address') AS agnl_agn_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_twn_name') AS agnl_agn_twn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_reg_code') AS agnl_agn_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_contact_person') AS agnl_agn_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_tel1') AS agnl_agn_tel1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_fax') AS agnl_agn_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address') AS agnl_agn_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_date_created') AS agnl_agn_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_check_date') AS agnl_agn_check_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_loaded') AS agnl_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_branch_name') AS agnl_agn_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_pin') AS agnl_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_bank_branch') AS agnl_bank_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_bank_acc_no') AS agnl_bank_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_sms_no') AS agnl_sms_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_channel') AS agnl_channel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_sht_desc') AS agnl_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_act_code') AS agnl_agn_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_account_manager') AS agnl_account_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_accm_acc_no') AS agnl_accm_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agencies_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
