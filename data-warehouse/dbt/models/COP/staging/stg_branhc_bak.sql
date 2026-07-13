-- source: COP.tq_crm.branhc_bak  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_code')) AS brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_sht_desc')) AS brn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_reg_code')) AS brn_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_name')) AS brn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_phy_addrs')) AS brn_phy_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_email_addrs')) AS brn_email_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_POST_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_POST_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_post_addrs')) AS brn_post_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_twn_code')) AS brn_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_cou_code')) AS brn_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_contact')) AS brn_contact,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_manager')) AS brn_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_tel')) AS brn_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_fax')) AS brn_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_GEN_POL_CLM'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_GEN_POL_CLM'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_gen_pol_clm')) AS brn_gen_pol_clm,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_BNS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_BNS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_bns_code')) AS brn_bns_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_agn_code')) AS brn_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_post_level')) AS brn_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_MNGR_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_mngr_allowed')) AS brn_mngr_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_OVERIDE_COMM_EARNED'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_overide_comm_earned')) AS brn_overide_comm_earned,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_ZIP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRN_ZIP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_zip_code')) AS brn_zip_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_BRA_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_BRA_MNGR_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_bra_mngr_seq_no')) AS brn_bra_mngr_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_agn_seq_no')) AS brn_agn_seq_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'branhc_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
