-- source: COP.tq_crm.tqc_regions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_code')) AS reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_org_code')) AS reg_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_sht_desc')) AS reg_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_name')) AS reg_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_wef')) AS reg_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_wet')) AS reg_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_agn_code')) AS reg_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_post_level')) AS reg_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_mngr_allowed')) AS reg_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_overide_comm_earned')) AS reg_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_BRN_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_BRN_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_brn_mngr_seq_no')) AS reg_brn_mngr_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_agn_seq_no')) AS reg_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_pol_seq')) AS reg_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_prop_seq')) AS reg_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_pre_contract_agn_seq_no')) AS reg_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_compt_ov_on_own_buss')) AS reg_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_bbr_ref_code')) AS reg_bbr_ref_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_loc_code')) AS reg_loc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_OLD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_OLD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_old_sht_desc')) AS reg_old_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_ZON_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_ZON_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_zon_code')) AS reg_zon_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_PROVINCE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REG_PROVINCE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_province_code')) AS reg_province_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_created_by')) AS reg_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_created_date')) AS reg_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_modified_by')) AS reg_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REG_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'REG_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'reg_modified_date')) AS reg_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
