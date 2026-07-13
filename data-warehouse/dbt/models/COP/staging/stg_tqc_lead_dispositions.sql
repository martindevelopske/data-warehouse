-- source: COP.tq_crm.tqc_lead_dispositions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LDD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldd_code')) AS ldd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LDD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ldd_name')) AS ldd_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDD_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'LDD_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ldd_description')) AS ldd_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_lead_dispositions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
