-- source: COP.tq_crm.tqc_branch_units_data_load  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_sht_desc')) AS brud_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_name')) AS brud_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_agency_code')) AS brud_agency_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agency_name')) AS brud_agency_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_AGENCY_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agency_sht_desc')) AS brud_agency_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_supervisor')) AS brud_supervisor,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_status')) AS brud_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agn_code')) AS brud_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_manager')) AS brud_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_post_level')) AS brud_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_mngr_allowed')) AS brud_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_overide_comm_earned')) AS brud_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agn_seq_no')) AS brud_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_UNT_SHT_DESC_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_unt_sht_desc_prefix')) AS brud_unt_sht_desc_prefix,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_compt_ov_on_own_buss')) AS brud_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_POL_SEQ'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_POL_SEQ'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_pol_seq')) AS brud_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRUD_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_prop_seq')) AS brud_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_pre_contract_agn_seq_no')) AS brud_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_date_created')) AS brud_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_MAN_PRM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRUD_MAN_PRM_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'brud_man_prm_date')) AS brud_man_prm_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_AGENTS_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRUD_AGENTS_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_agents_sequence_no')) AS brud_agents_sequence_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRUD_TEAMMANAGER_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRUD_TEAMMANAGER_SEQUENCE_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_teammanager_sequence_no')) AS brud_teammanager_sequence_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_units_data_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
