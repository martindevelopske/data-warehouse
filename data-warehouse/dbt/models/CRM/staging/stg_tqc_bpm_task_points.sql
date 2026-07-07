-- source: CRM.tq_crm.tqc_bpm_task_points  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_code') AS tbtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_sprc_code') AS tbtp_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_desc') AS tptp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_sht_desc') AS tptp_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tptp_sys_code') AS tptp_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bpm_task_points'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
