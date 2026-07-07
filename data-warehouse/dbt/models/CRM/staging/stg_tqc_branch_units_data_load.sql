-- source: CRM.tq_crm.tqc_branch_units_data_load  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_sht_desc') AS brud_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_name') AS brud_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_agency_code') AS brud_agency_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agency_name') AS brud_agency_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agency_sht_desc') AS brud_agency_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_supervisor') AS brud_supervisor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_status') AS brud_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agn_code') AS brud_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_manager') AS brud_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_post_level') AS brud_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_mngr_allowed') AS brud_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_overide_comm_earned') AS brud_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_agn_seq_no') AS brud_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_unt_sht_desc_prefix') AS brud_unt_sht_desc_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_compt_ov_on_own_buss') AS brud_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_pol_seq') AS brud_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_prop_seq') AS brud_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_pre_contract_agn_seq_no') AS brud_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_date_created') AS brud_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brud_man_prm_date') AS brud_man_prm_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_agents_sequence_no') AS brud_agents_sequence_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brud_teammanager_sequence_no') AS brud_teammanager_sequence_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_units_data_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
