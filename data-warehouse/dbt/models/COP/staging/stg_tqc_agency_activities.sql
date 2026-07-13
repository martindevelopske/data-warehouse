-- source: COP.tq_crm.tqc_agency_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_code')) AS aac_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_acty_code')) AS aac_acty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_wef')) AS aac_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_ESTIMATE_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_ESTIMATE_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_estimate_wet')) AS aac_estimate_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_ACTUAL_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_ACTUAL_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_actual_wet')) AS aac_actual_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_remarks')) AS aac_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_agn_code')) AS aac_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_clnt_code')) AS aac_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_spr_code')) AS aac_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_sys_code')) AS aac_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_MKTR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_MKTR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_mktr_agn_code')) AS aac_mktr_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_BY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AAC_BY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_by_code')) AS aac_by_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_BY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_BY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_by_type')) AS aac_by_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AAC_REASONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AAC_REASONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aac_reasons')) AS aac_reasons,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
