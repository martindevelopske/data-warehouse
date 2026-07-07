-- source: CRM.tq_crm.tqc_sys_subunits_options  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_code') AS tsso_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_tsmsd_code') AS tsso_tsmsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_option_name') AS tsso_option_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_option_desc') AS tsso_option_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_order') AS tsso_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_type') AS tsso_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_subunits_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
