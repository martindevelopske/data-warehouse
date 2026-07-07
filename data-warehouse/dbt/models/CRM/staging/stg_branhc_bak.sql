-- source: CRM.tq_crm.branhc_bak  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_code')  AS brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_sht_desc') AS brn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_reg_code') AS brn_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_name') AS brn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_phy_addrs') AS brn_phy_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_email_addrs') AS brn_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_post_addrs') AS brn_post_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_twn_code') AS brn_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_cou_code') AS brn_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_contact') AS brn_contact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_manager') AS brn_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_tel')  AS brn_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_fax')  AS brn_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_gen_pol_clm') AS brn_gen_pol_clm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_bns_code') AS brn_bns_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_agn_code') AS brn_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_post_level') AS brn_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_mngr_allowed') AS brn_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_overide_comm_earned') AS brn_overide_comm_earned,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brn_zip_code') AS brn_zip_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_bra_mngr_seq_no') AS brn_bra_mngr_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_agn_seq_no') AS brn_agn_seq_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'branhc_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
