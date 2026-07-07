-- source: CRM.tq_crm.hte_tqc_branch_units  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_agn_code') AS bru_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_bra_code') AS bru_bra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_brn_code') AS bru_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_code')  AS bru_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bru_prop_seq') AS bru_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agency_name') AS bru_agency_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_agn_seq_no') AS bru_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_manager') AS bru_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_mngr_allowed') AS bru_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_name') AS bru_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_overide_comm_earned') AS bru_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_pol_seq') AS bru_pol_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_post_level') AS bru_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_sht_desc') AS bru_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_status') AS bru_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bru_supervisor') AS bru_supervisor,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_branch_units'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
