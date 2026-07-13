-- source: COP.tq_crm.tqc_currency_denominations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_code')) AS cud_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUD_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUD_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_cur_code')) AS cud_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUD_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CUD_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cud_value')) AS cud_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cud_name')) AS cud_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CUD_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CUD_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'cud_wef')) AS cud_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_currency_denominations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
