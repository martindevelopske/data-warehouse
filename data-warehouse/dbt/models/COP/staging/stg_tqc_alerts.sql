-- source: COP.tq_crm.tqc_alerts  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_code')) AS alrts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_alrt_code')) AS alrts_alrt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_sys_code')) AS alrts_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_agn_code')) AS alrts_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_clnt_code')) AS alrts_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_description')) AS alrts_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_date')) AS alrts_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_PERIOD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_PERIOD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_period')) AS alrts_period,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_user_code')) AS alrts_user_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DEST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_DEST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_dest_code')) AS alrts_dest_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DEST_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_DEST_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_dest_type')) AS alrts_dest_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_sht_desc')) AS alrts_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_status')) AS alrts_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_msgt_code')) AS alrts_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_SCREEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_SCREEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_screen')) AS alrts_screen,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_prepared_by')) AS alrts_prepared_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_PREPARE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_PREPARE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_prepare_date')) AS alrts_prepare_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_quot_code')) AS alrts_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_quot_no')) AS alrts_quot_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_pol_batch_no')) AS alrts_pol_batch_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_pol_policy_no')) AS alrts_pol_policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_claim_no')) AS alrts_claim_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_TO_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRTS_TO_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_to_send_date')) AS alrts_to_send_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_email_code')) AS alrts_email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DDD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_DDD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_ddd_code')) AS alrts_ddd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRTS_DDH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRTS_DDH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_ddh_code')) AS alrts_ddh_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_alerts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
