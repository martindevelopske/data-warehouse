-- source: COP.tq_crm.hte_tqc_currency_rates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_rate')) AS crt_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_base_cur_code')) AS crt_base_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_code')) AS crt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_created_date')) AS crt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_cur_code')) AS crt_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_date')) AS crt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_org_code')) AS crt_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_stgcr_code')) AS crt_stgcr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_UPDATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_UPDATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_updated_date')) AS crt_updated_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_wef')) AS crt_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_wet')) AS crt_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_created_by')) AS crt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'crt_updated_by')) AS crt_updated_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_currency_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
