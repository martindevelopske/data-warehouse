-- source: COP.tq_crm.tqc_report_groups  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'trg_code')) AS trg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trg_name')) AS trg_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_report_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
