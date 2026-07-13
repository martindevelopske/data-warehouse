-- source: COP.tq_crm.lms_hrchy_inv_comm_ov  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_code')) AS hico_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_PNDPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_PNDPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_pndpo_code')) AS hico_pndpo_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_RCT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HICO_RCT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'hico_rct_date')) AS hico_rct_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_agn_code')) AS hico_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_OV_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_OV_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_agn_code')) AS hico_ov_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_AGNH_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_AGNH_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_agnh_rank')) AS hico_agnh_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_REFERRING_AGN_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_REFERRING_AGN_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_referring_agn_rank')) AS hico_referring_agn_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_amt')) AS hico_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_OV_COMM_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_OV_COMM_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_comm_rate')) AS hico_ov_comm_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_OV_COMM_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_OV_COMM_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_comm_amt')) AS hico_ov_comm_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_WHT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_WHT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_wht_rate')) AS hico_wht_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_WHT_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HICO_WHT_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_wht_amt')) AS hico_wht_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HICO_OV_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HICO_OV_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'hico_ov_type')) AS hico_ov_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'lms_hrchy_inv_comm_ov'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
