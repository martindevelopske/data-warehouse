-- source: CRM.tq_crm.tqc_system_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description') AS rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file') AS rpt_data_file,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level') AS rpt_applctn_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active') AS rpt_active,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_rsm_code') AS rpt_rsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_order') AS rpt_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_prnt_srv_appl') AS rpt_prnt_srv_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_print_srvc_appl') AS rpt_print_srvc_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_sht_desc') AS rpt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_update') AS rpt_update,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_visible') AS rpt_visible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_type') AS rpt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
