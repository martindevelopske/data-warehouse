-- source: CRM.tq_crm.tqc_org_subdivisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_code') AS osd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_parent_osd_code') AS osd_parent_osd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_dlt_code') AS osd_dlt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_odl_code') AS osd_odl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_name') AS osd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_wef')  AS osd_wef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_div_head_agn_code') AS osd_div_head_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_sys_code') AS osd_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_brn_code') AS osd_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_reg_code') AS osd_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_post_level') AS osd_post_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_manager_allwd') AS osd_manager_allwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_over_comm_earn') AS osd_over_comm_earn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_id')    AS osd_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_parent_id') AS osd_parent_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_wet')  AS osd_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_status') AS osd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_location_code') AS osd_location_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_location') AS osd_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_urban_area') AS osd_urban_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_compt_ov_on_own_buss') AS osd_compt_ov_on_own_buss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_agn_seq_no') AS osd_agn_seq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osd_unit_prefix') AS osd_unit_prefix,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_subdivisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
