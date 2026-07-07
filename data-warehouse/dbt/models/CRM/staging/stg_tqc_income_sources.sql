-- source: CRM.tq_crm.tqc_income_sources  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'income_code') AS income_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'income_name') AS income_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'income_sht_desc') AS income_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_income_sources'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
