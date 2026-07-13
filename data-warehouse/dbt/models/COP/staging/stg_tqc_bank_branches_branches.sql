-- source: COP.tq_crm.tqc_bank_branches_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_code')) AS bbb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_brn_code')) AS bbb_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_sht_desc')) AS bbb_brn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRN_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BRN_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_reg_code')) AS bbb_brn_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_name')) AS bbb_brn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRN_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BRN_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_phy_addrs')) AS bbb_brn_phy_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_code')) AS bbb_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_BBR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_bnk_code')) AS bbb_bbr_bnk_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BBR_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_branch_name')) AS bbb_bbr_branch_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_sht_desc')) AS bbb_bbr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BBR_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_physical_addrs')) AS bbb_bbr_physical_addrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bank_branches_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
