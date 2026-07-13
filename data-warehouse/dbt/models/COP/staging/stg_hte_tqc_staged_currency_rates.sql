-- source: COP.tq_crm.hte_tqc_staged_currency_rates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_base_cur_code')) AS stgcr_base_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_code')) AS stgcr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_cur_code')) AS stgcr_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_staged_currency_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
