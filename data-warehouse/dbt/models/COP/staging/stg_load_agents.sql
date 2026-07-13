-- source: COP.tq_crm.load_agents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agentname')) AS agentname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGTTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGTTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agttype')) AS agttype,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCOUNT'), JSONExtractString(if(op = 'd', before_data, after_data), 'account')) AS account,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR1'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR1'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr1')) AS addr1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BOX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BOX'), JSONExtractString(if(op = 'd', before_data, after_data), 'box')) AS box,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'town')) AS town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'A_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'A_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_twn_code')) AS a_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'A_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'A_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_act_code')) AS a_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'A_AGNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'A_AGNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_agnt_code')) AS a_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
