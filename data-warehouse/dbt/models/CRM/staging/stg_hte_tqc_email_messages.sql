-- source: CRM.tq_crm.hte_tqc_email_messages  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_agn_code') AS email_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_clnt_code') AS email_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_code') AS email_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_date') AS email_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_send_date') AS email_send_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_sys_code') AS email_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_address') AS email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_aggregator') AS email_aggregator,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_attachment_name') AS email_attachment_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_bcc_addresses') AS email_bcc_addresses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_cc_addresses') AS email_cc_addresses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_clm_no') AS email_clm_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_msg') AS email_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_pol_code') AS email_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_pol_no') AS email_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_by') AS email_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_quot_code') AS email_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_sender_addres') AS email_sender_addres,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_sent_response') AS email_sent_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_status') AS email_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_subj') AS email_subj,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_sys_module') AS email_sys_module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_email_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
