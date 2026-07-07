-- source: CRM.tq_crm.tqc_leads_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lacts_code') AS lacts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lacts_lds_code') AS lacts_lds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lacts_act_code') AS lacts_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_leads_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
