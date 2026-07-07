-- source: CRM.tq_crm.tqc_zones  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_code')  AS zon_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_org_code') AS zon_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_sht_desc') AS zon_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_name') AS zon_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_wef')  AS zon_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_wet')  AS zon_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_agn_code') AS zon_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_post_level') AS zon_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_mngr_allowed') AS zon_mngr_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_overide_comm_earned') AS zon_overide_comm_earned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_reg_mngr_seq_no') AS zon_reg_mngr_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_agn_seq_no') AS zon_agn_seq_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_pol_seq') AS zon_pol_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_prop_seq') AS zon_prop_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_pre_contract_agn_seq_no') AS zon_pre_contract_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_compt_ov_on_own_buss') AS zon_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_bbr_ref_code') AS zon_bbr_ref_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'zon_loc_code') AS zon_loc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_created_by') AS zon_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_created_date') AS zon_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_modified_by') AS zon_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zon_modified_date') AS zon_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_zones'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
