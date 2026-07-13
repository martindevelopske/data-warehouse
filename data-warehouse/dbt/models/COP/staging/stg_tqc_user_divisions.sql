-- source: COP.tq_crm.tqc_user_divisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_code')) AS usd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_usr_code')) AS usd_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USD_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USD_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_div_code')) AS usd_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'usd_default')) AS usd_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
