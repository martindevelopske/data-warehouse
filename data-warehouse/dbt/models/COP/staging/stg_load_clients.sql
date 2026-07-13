-- source: COP.tq_crm.load_clients  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SHORTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SHORTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'shortname')) AS shortname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clientname')) AS clientname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OLDCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'oldcode')) AS oldcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BOX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BOX'), JSONExtractString(if(op = 'd', before_data, after_data), 'box')) AS box,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'town')) AS town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')) AS loaded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')) AS agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber')) AS idnumber,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
