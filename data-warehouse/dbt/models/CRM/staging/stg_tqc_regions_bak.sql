-- source: CRM.tq_crm.tqc_regions_bak  topic: CRM_tq_crm_reference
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
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_regions_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
