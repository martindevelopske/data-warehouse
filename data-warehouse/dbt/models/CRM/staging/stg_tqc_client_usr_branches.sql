-- source: CRM.tq_crm.tqc_client_usr_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_code') AS tcub_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_acwa_code') AS tcub_acwa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_tcb_code') AS tcub_tcb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcub_default') AS tcub_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_usr_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
