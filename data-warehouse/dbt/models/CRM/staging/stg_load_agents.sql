-- source: CRM.tq_crm.load_agents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentname') AS agentname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agttype')  AS agttype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr1')    AS addr1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'box')      AS box,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_twn_code') AS a_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_act_code') AS a_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_agnt_code') AS a_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
