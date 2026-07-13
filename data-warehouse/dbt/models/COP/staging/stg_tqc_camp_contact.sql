-- source: COP.tq_crm.tqc_camp_contact  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_code')) AS cmc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_agn_code')) AS cmc_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMC_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMC_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmc_date')) AS cmc_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMC_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMC_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_cmp_code')) AS cmc_cmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_camp_contact'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
