-- source: COP.tq_crm.tqc_serv_req_ecalations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_code')) AS sre_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_srt_code')) AS sre_srt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_LVL_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_LVL_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_duration')) AS sre_lvl_duration,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_LVL_ONE_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_LVL_ONE_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_one_assignee')) AS sre_lvl_one_assignee,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_LVL_TWO_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_LVL_TWO_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_two_duration')) AS sre_lvl_two_duration,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRE_LVL_TWO_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRE_LVL_TWO_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_two_assignee')) AS sre_lvl_two_assignee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_req_ecalations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
