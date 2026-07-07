-- source: CRM.tq_crm.tqc_agencies_emails  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code') AS agnl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no') AS agnl_agn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_account_type') AS agnl_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_name') AS agnl_agn_acc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address') AS agnl_agn_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address1') AS agnl_agn_email_address1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address2') AS agnl_agn_email_address2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address3') AS agnl_agn_email_address3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address4') AS agnl_agn_email_address4,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address5') AS agnl_agn_email_address5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address6') AS agnl_agn_email_address6,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address7') AS agnl_agn_email_address7,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address8') AS agnl_agn_email_address8,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address9') AS agnl_agn_email_address9,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address10') AS agnl_agn_email_address10,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address11') AS agnl_agn_email_address11,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agencies_emails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
