-- source: COP.tq_crm.tqc_camp_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_code')) AS cma_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMA_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMA_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_cmp_code')) AS cma_cmp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMA_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMA_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_act_code')) AS cma_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_camp_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
