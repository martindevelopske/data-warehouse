-- source: COP.tq_crm.tqc_branch_agencies  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_code')) AS bra_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRA_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_brn_code')) AS bra_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_sht_desc')) AS bra_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_name')) AS bra_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_status')) AS bra_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_manager')) AS bra_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_agn_code')) AS bra_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_post_level')) AS bra_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_mngr_allowed')) AS bra_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_overide_comm_earned')) AS bra_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_BRU_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_BRU_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_bru_mngr_seq_no')) AS bra_bru_mngr_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_agn_seq_no')) AS bra_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_unt_sht_desc_prefix')) AS bra_unt_sht_desc_prefix,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRA_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_pol_seq')) AS bra_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRA_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_prop_seq')) AS bra_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_pre_contract_agn_seq_no')) AS bra_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRA_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRA_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bra_compt_ov_on_own_buss')) AS bra_compt_ov_on_own_buss,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
