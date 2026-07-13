-- source: COP.tq_crm.tqc_missed_agents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEWID'), JSONExtractString(if(op = 'd', before_data, after_data), 'NEWID'), JSONExtractString(if(op = 'd', before_data, after_data), 'newid')) AS newid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'oldcode')) AS oldcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent')) AS agent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LISENCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LISENCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lisence')) AS lisence,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LISENCEDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LISENCEDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lisencedate')) AS lisencedate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_missed_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
