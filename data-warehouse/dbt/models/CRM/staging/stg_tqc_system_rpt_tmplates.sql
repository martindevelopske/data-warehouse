-- source: CRM.tq_crm.tqc_system_rpt_tmplates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpt_code') AS srpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpt_sys_code') AS srpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_name') AS srpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_description') AS srpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_data_file') AS srpt_data_file,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_applctn_level') AS srpt_applctn_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_active') AS srpt_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_sys_xml') AS srpt_sys_xml,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_sys_tmp') AS srpt_sys_tmp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_cus_xml') AS srpt_cus_xml,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_cus_tmp') AS srpt_cus_tmp,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_rpt_tmplates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
