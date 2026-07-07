-- source: CRM.tq_crm.tqc_client_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_code')  AS tcb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_clnt_code') AS tcb_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_sht_desc') AS tcb_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_name') AS tcb_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_cou_code') AS tcb_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_sts_code') AS tcb_sts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_twn_code') AS tcb_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_physical_address') AS tcb_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_postal_address') AS tcb_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_postal_code') AS tcb_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_email') AS tcb_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_landline_number') AS tcb_landline_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_phone_number') AS tcb_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
