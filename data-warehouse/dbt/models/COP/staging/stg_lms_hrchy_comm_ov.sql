-- source: COP.tq_crm.lms_hrchy_comm_ov  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_code')) AS hco_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_OPRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_OPRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_opri_code')) AS hco_opri_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_RCT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HCO_RCT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'hco_rct_date')) AS hco_rct_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_FROM_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_FROM_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_div_head_agn_code')) AS hco_from_div_head_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_TO_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_TO_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_div_head_agn_code')) AS hco_to_div_head_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_FROM_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_FROM_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_rank')) AS hco_from_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_TO_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_TO_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_rank')) AS hco_to_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_amt')) AS hco_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_OV_COMM_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_OV_COMM_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ov_comm_rate')) AS hco_ov_comm_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_OV_COMM_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_OV_COMM_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ov_comm_amt')) AS hco_ov_comm_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_WHT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_WHT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_wht_rate')) AS hco_wht_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_WHT_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_WHT_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_wht_amt')) AS hco_wht_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_OV_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HCO_OV_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'hco_ov_type')) AS hco_ov_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_dlt_code')) AS hco_dlt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_CI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_CI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ci_code')) AS hco_ci_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_FROM_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_FROM_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_osd_id')) AS hco_from_osd_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_TO_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_TO_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_osd_id')) AS hco_to_osd_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCO_PNDPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HCO_PNDPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_pndpo_code')) AS hco_pndpo_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'lms_hrchy_comm_ov'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
