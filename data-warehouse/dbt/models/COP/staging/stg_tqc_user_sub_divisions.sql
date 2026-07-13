-- source: COP.tq_crm.tqc_user_sub_divisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_code')) AS ussd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USSD_SDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USSD_SDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_sdiv_code')) AS ussd_sdiv_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USSD_USD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USSD_USD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_usd_code')) AS ussd_usd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USSD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USSD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ussd_default')) AS ussd_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_sub_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
