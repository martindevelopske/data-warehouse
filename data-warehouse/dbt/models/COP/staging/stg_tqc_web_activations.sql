-- source: COP.tq_crm.tqc_web_activations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_addrs')) AS email_addrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_activations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
