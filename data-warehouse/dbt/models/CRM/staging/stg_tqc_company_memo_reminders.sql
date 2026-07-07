-- source: CRM.tq_crm.tqc_company_memo_reminders  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_code') AS remndr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remndr_date') AS remndr_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_comem_code') AS remndr_comem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remndr_user') AS remndr_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_num') AS remndr_num,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_company_memo_reminders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
