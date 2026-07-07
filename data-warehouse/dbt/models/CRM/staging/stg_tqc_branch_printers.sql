-- source: CRM.tq_crm.tqc_branch_printers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_code')  AS brp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_brn_code') AS brp_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_div_code') AS brp_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brp_printer_name') AS brp_printer_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_printers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
