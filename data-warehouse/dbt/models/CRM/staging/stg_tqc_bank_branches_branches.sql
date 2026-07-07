-- source: CRM.tq_crm.tqc_bank_branches_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_code')  AS bbb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_brn_code') AS bbb_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_sht_desc') AS bbb_brn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_reg_code') AS bbb_brn_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_name') AS bbb_brn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_brn_phy_addrs') AS bbb_brn_phy_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_code') AS bbb_bbr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_bnk_code') AS bbb_bbr_bnk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_branch_name') AS bbb_bbr_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_sht_desc') AS bbb_bbr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bbr_physical_addrs') AS bbb_bbr_physical_addrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bank_branches_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
