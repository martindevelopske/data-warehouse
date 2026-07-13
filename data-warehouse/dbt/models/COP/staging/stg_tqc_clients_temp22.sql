-- source: COP.tq_crm.tqc_clients_temp22  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'name')) AS name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLIENTID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientid')) AS clientid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')) AS id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clients_temp22'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
