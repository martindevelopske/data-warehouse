-- source: COP.tq_crm.tqc_company_memo_reminders  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'REMNDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REMNDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_code')) AS remndr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REMNDR_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'REMNDR_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'remndr_date')) AS remndr_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REMNDR_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REMNDR_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_comem_code')) AS remndr_comem_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REMNDR_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'REMNDR_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'remndr_user')) AS remndr_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REMNDR_NUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REMNDR_NUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'remndr_num')) AS remndr_num,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_company_memo_reminders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
