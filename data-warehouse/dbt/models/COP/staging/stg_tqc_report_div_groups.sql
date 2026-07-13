-- source: COP.tq_crm.tqc_report_div_groups  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_code')) AS rdg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDG_TRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDG_TRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_trg_code')) AS rdg_trg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDG_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDG_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdg_div_code')) AS rdg_div_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_report_div_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
