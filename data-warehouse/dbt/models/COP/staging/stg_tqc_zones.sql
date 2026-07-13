-- source: COP.tq_crm.tqc_zones  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_code')) AS zon_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_org_code')) AS zon_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_sht_desc')) AS zon_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_name')) AS zon_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_wef')) AS zon_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_wet')) AS zon_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_agn_code')) AS zon_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_post_level')) AS zon_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_mngr_allowed')) AS zon_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_overide_comm_earned')) AS zon_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_REG_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_REG_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_reg_mngr_seq_no')) AS zon_reg_mngr_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_agn_seq_no')) AS zon_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_POL_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_pol_seq')) AS zon_pol_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_PROP_SEQ'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_prop_seq')) AS zon_prop_seq,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_PRE_CONTRACT_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_pre_contract_agn_seq_no')) AS zon_pre_contract_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_compt_ov_on_own_buss')) AS zon_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_bbr_ref_code')) AS zon_bbr_ref_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ZON_LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_loc_code')) AS zon_loc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_created_by')) AS zon_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_created_date')) AS zon_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_modified_by')) AS zon_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ZON_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ZON_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'zon_modified_date')) AS zon_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_zones'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
