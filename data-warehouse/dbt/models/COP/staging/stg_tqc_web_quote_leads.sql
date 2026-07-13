-- source: COP.tq_crm.tqc_web_quote_leads  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WQL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_code')) AS wql_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_FULL_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'WQL_FULL_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'wql_full_names')) AS wql_full_names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'WQL_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'wql_email_address')) AS wql_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_COU_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WQL_COU_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_cou_id')) AS wql_cou_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'WQL_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'wql_mobile_number')) AS wql_mobile_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WQL_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WQL_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wql_quot_code')) AS wql_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_quote_leads'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
