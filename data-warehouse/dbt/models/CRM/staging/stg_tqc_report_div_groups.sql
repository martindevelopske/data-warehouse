-- source: CRM.tq_crm.tqc_report_div_groups  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_code')  AS rdg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_trg_code') AS rdg_trg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_div_code') AS rdg_div_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_report_div_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
