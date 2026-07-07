-- source: CRM.tq_crm.tqc_branch_agencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_code')  AS bra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_brn_code') AS bra_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_sht_desc') AS bra_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_name') AS bra_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_status') AS bra_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_manager') AS bra_manager,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_agn_code') AS bra_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_post_level') AS bra_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_mngr_allowed') AS bra_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_overide_comm_earned') AS bra_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_bru_mngr_seq_no') AS bra_bru_mngr_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_agn_seq_no') AS bra_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_unt_sht_desc_prefix') AS bra_unt_sht_desc_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_pol_seq') AS bra_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra_prop_seq') AS bra_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_pre_contract_agn_seq_no') AS bra_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bra_compt_ov_on_own_buss') AS bra_compt_ov_on_own_buss,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
