-- source: COP.tq_crm.tqc_mobile_pymnt_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_code')) AS mpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'MPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'mpt_sht_desc')) AS mpt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'MPT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'mpt_desc')) AS mpt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_MIN_AMT_ALLOWED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MPT_MIN_AMT_ALLOWED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_min_amt_allowed')) AS mpt_min_amt_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_MAX_AMT_ALLOWED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MPT_MAX_AMT_ALLOWED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_max_amt_allowed')) AS mpt_max_amt_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MPT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MPT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_cou_code')) AS mpt_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_mobile_pymnt_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
