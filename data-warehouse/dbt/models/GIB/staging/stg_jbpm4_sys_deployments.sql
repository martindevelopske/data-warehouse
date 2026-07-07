-- source: CRM.tq_crm.jbpm4_sys_deployments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jsd_sys_code') AS jsd_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jsd_jpdl_name') AS jsd_jpdl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jsd_jpdl_file_name') AS jsd_jpdl_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'jbpm4_sys_deployments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
