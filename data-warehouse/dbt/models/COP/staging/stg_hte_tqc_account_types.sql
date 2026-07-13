-- source: COP.tq_crm.hte_tqc_account_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')) AS act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_COMM_RESERVE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_COMM_RESERVE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_comm_reserve_rate')) AS act_comm_reserve_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_COMMISION_LEVY_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_COMMISION_LEVY_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_commision_levy_rate')) AS act_commision_levy_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_LTA_WHTX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_LTA_WHTX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_lta_whtx_rate')) AS act_lta_whtx_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_MAX_ADV_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_MAX_ADV_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_max_adv_amt')) AS act_max_adv_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_OVERIDE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_OVERIDE_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_overide_rate')) AS act_overide_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_VAT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_VAT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_vat_rate')) AS act_vat_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_WTHTX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_WTHTX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_wthtx_rate')) AS act_wthtx_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_created_date')) AS act_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_MAX_ADV_RPYMT_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_MAX_ADV_RPYMT_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_max_adv_rpymt_prd')) AS act_max_adv_rpymt_prd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_modified_date')) AS act_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_org_code')) AS act_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_account_type')) AS act_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_created_by')) AS act_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_format')) AS act_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ID_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_ID_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_serial_format')) AS act_id_serial_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_modified_by')) AS act_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_NO_GEN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_NO_GEN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_no_gen_code')) AS act_no_gen_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_odl_code')) AS act_odl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_RCPTS_INCLUDE_COMM'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_RCPTS_INCLUDE_COMM'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_rcpts_include_comm')) AS act_rcpts_include_comm,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_TYPE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_TYPE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_type_id')) AS act_type_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_type_sht_desc')) AS act_type_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_account_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
