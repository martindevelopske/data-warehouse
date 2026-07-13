-- source: COP.tq_crm.tqc_branch_agencies_data_load  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRAD_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_brn_code')) AS brad_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_sht_desc')) AS brad_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_name')) AS brad_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_status')) AS brad_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_manager')) AS brad_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_agn_code')) AS brad_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_post_level')) AS brad_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_mngr_allowed')) AS brad_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_overide_comm_earned')) AS brad_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_BRU_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_BRU_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_bru_mngr_seq_no')) AS brad_bru_mngr_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_agn_seq_no')) AS brad_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_unt_sht_desc_prefix')) AS brad_unt_sht_desc_prefix,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRAD_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_pol_seq')) AS brad_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRAD_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_prop_seq')) AS brad_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_pre_contract_agn_seq_no')) AS brad_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_compt_ov_on_own_buss')) AS brad_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRAD_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRAD_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brad_brn_name')) AS brad_brn_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_agencies_data_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
