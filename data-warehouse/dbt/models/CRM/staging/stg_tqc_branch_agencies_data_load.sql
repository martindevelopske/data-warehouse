-- source: CRM.tq_crm.tqc_branch_agencies_data_load  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_brn_code') AS brad_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_sht_desc') AS brad_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_name') AS brad_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_status') AS brad_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_manager') AS brad_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_agn_code') AS brad_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_post_level') AS brad_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_mngr_allowed') AS brad_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_overide_comm_earned') AS brad_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_bru_mngr_seq_no') AS brad_bru_mngr_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_agn_seq_no') AS brad_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_unt_sht_desc_prefix') AS brad_unt_sht_desc_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_pol_seq') AS brad_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brad_prop_seq') AS brad_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_pre_contract_agn_seq_no') AS brad_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_compt_ov_on_own_buss') AS brad_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brad_brn_name') AS brad_brn_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_agencies_data_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
