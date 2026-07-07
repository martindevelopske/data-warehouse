-- source: CRM.tq_crm.tqc_insurance_purpose  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insp_code') AS insp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insp_name') AS insp_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_insurance_purpose'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
