-- source: COP.tq_crm.tqc_direct_debit_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddr_code')) AS ddr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDR_REPORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDR_REPORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddr_report_description')) AS ddr_report_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_direct_debit_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
