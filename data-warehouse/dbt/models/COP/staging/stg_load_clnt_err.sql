-- source: COP.tq_crm.load_clnt_err  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SHORTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SHORTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'shortname')) AS shortname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'oldcode')) AS oldcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR'), JSONExtractString(if(op = 'd', before_data, after_data), 'err')) AS err,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_clnt_err'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
