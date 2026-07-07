-- source: CRM.tq_crm.tqc_regions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_code')  AS reg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_org_code') AS reg_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_sht_desc') AS reg_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_name') AS reg_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_wef')  AS reg_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_wet')  AS reg_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_agn_code') AS reg_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_post_level') AS reg_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_mngr_allowed') AS reg_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_overide_comm_earned') AS reg_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_brn_mngr_seq_no') AS reg_brn_mngr_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_agn_seq_no') AS reg_agn_seq_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_pol_seq') AS reg_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_prop_seq') AS reg_prop_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_pre_contract_agn_seq_no') AS reg_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_compt_ov_on_own_buss') AS reg_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_bbr_ref_code') AS reg_bbr_ref_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_loc_code') AS reg_loc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_old_sht_desc') AS reg_old_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_zon_code') AS reg_zon_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_province_code') AS reg_province_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_created_by') AS reg_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_created_date') AS reg_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_modified_by') AS reg_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_modified_date') AS reg_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
