-- source: COP.tq_crm.tqc_bpm_tickets_bak  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_code')) AS tckt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_sys_code')) AS tckt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_sys_module')) AS tckt_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_clnt_code')) AS tckt_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_agn_code')) AS tckt_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_pol_code')) AS tckt_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_pol_no')) AS tckt_pol_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_clm_no')) AS tckt_clm_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_quot_code')) AS tckt_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_by')) AS tckt_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_date')) AS tckt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_PROCESS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_PROCESS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_process_id')) AS tckt_process_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_QUO_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_QUO_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_quo_no')) AS tckt_quo_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_sprsa_code')) AS tckt_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_ENDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_ENDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_endr_code')) AS tckt_endr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_PROD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_PROD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_prod_type')) AS tckt_prod_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_to')) AS tckt_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_remarks')) AS tckt_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_ENDORSEMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_ENDORSEMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_endorsement')) AS tckt_endorsement,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_TRANSNO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_TRANSNO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_transno')) AS tckt_transno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCKT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_active')) AS tckt_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCKT_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCKT_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_prp_code')) AS tckt_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bpm_tickets_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
