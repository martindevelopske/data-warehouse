-- source: COP.tq_crm.tqc_branch_units  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_code')) AS bru_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_brn_code')) AS bru_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_sht_desc')) AS bru_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_name')) AS bru_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_supervisor')) AS bru_supervisor,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_status')) AS bru_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_agn_code')) AS bru_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_BRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_BRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_bra_code')) AS bru_bra_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_manager')) AS bru_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_post_level')) AS bru_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_mngr_allowed')) AS bru_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_overide_comm_earned')) AS bru_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agn_seq_no')) AS bru_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_unt_sht_desc_prefix')) AS bru_unt_sht_desc_prefix,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_compt_ov_on_own_buss')) AS bru_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_POL_SEQ'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_POL_SEQ'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_pol_seq')) AS bru_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_prop_seq')) AS bru_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_pre_contract_agn_seq_no')) AS bru_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_date_created')) AS bru_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_MAN_PRM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_MAN_PRM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_man_prm_date')) AS bru_man_prm_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_AGENTS_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_AGENTS_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_agents_sequence_no')) AS bru_agents_sequence_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_TEAMMANAGER_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRU_TEAMMANAGER_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_teammanager_sequence_no')) AS bru_teammanager_sequence_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_AGENCY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_AGENCY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agency_name')) AS bru_agency_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRU_MAN_DM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRU_MAN_DM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bru_man_dm_date')) AS bru_man_dm_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_units'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
