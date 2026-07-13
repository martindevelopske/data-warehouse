-- source: COP.tq_crm.tqc_branch_printers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_code')) AS brp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_brn_code')) AS brp_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRP_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BRP_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'brp_div_code')) AS brp_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRP_PRINTER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRP_PRINTER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'brp_printer_name')) AS brp_printer_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_printers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
