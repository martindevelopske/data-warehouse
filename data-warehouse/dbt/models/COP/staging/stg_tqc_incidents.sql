-- source: COP.tq_crm.tqc_incidents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_code')) AS inc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_brn_code')) AS inc_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_DEP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_DEP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_dep_code')) AS inc_dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_inct_code')) AS inc_inct_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_inct_sht_desc')) AS inc_inct_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_date')) AS inc_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_ORIGIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_ORIGIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_origin')) AS inc_origin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_ADDRESSED_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_ADDRESSED_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_addressed_to')) AS inc_addressed_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_RECEIVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_RECEIVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_received_by')) AS inc_received_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_remarks')) AS inc_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_pol_code')) AS inc_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_pol_policy_no')) AS inc_pol_policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_POL_REN_ENDOS_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_POL_REN_ENDOS_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_pol_ren_endos_no')) AS inc_pol_ren_endos_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_clm_no')) AS inc_clm_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_PPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_PPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_ppr_code')) AS inc_ppr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_MKT_PROP_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_MKT_PROP_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_mkt_prop_no')) AS inc_mkt_prop_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INCC_MAILED'), JSONExtractString(if(op = 'd', before_data, after_data), 'INCC_MAILED'), JSONExtractString(if(op = 'd', before_data, after_data), 'incc_mailed')) AS incc_mailed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_idep_code')) AS inc_idep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_RECEIPT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_RECEIPT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_receipt_dt')) AS inc_receipt_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_BRN_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_BRN_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_brn_from')) AS inc_brn_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_PROPOSAL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_PROPOSAL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_proposal_no')) AS inc_proposal_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_quot_no')) AS inc_quot_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_sht_desc')) AS inc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_email_code')) AS inc_email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_SMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_SMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_sms_code')) AS inc_sms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_EDOCS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_EDOCS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_edocs_code')) AS inc_edocs_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_DEPICT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INC_DEPICT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_depict_code')) AS inc_depict_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_IDEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_IDEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_idep_sht_desc')) AS inc_idep_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INC_SEND_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INC_SEND_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inc_send_email')) AS inc_send_email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_incidents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
