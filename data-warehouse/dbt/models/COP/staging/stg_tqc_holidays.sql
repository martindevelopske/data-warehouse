-- source: COP.tq_crm.tqc_holidays  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'HLD_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HLD_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'hld_date')) AS hld_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HLD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'HLD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'hld_desc')) AS hld_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_holidays'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
