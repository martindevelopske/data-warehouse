-- source: CRM.tq_crm.tqc_email_dms_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_code') AS emrpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_sprr_code') AS emrpt_sprr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_desc') AS emrpt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_type') AS emrpt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_email_dms_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
