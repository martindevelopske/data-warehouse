-- source: COP.tq_crm.temp_client_short_desc  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_code')) AS client_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'temp_client_short_desc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
