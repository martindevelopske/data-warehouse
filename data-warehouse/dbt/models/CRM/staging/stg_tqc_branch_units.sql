-- source: CRM.tq_crm.tqc_branch_units  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_code')  AS bru_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_brn_code') AS bru_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_sht_desc') AS bru_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_name') AS bru_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_supervisor') AS bru_supervisor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_status') AS bru_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_agn_code') AS bru_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_bra_code') AS bru_bra_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_manager') AS bru_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_post_level') AS bru_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_mngr_allowed') AS bru_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_overide_comm_earned') AS bru_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agn_seq_no') AS bru_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_unt_sht_desc_prefix') AS bru_unt_sht_desc_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_compt_ov_on_own_buss') AS bru_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_pol_seq') AS bru_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_prop_seq') AS bru_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_pre_contract_agn_seq_no') AS bru_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_date_created') AS bru_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_man_prm_date') AS bru_man_prm_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_agents_sequence_no') AS bru_agents_sequence_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_teammanager_sequence_no') AS bru_teammanager_sequence_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agency_name') AS bru_agency_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_man_dm_date') AS bru_man_dm_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_units'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
