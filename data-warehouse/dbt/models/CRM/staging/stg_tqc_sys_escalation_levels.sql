-- source: CRM.tq_crm.tqc_sys_escalation_levels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_code') AS tsel_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_jsd_sys_code') AS tsel_jsd_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsel_jsd_jpdl_name') AS tsel_jsd_jpdl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsel_activity_name') AS tsel_activity_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_level') AS tsel_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_assignee') AS tsel_assignee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_duration') AS tsel_duration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_cc')   AS tsel_cc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_tsrc_code') AS tsel_tsrc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_msgt_code') AS tsel_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_escalation_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
