-- source: COP.tq_crm.tqc_fa_agents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agn_code')) AS fa_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_AGN_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FA_AGN_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agn_org_code')) AS fa_agn_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'FA_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'fa_agn_sht_desc')) AS fa_agn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_TEAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FA_TEAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_team_code')) AS fa_team_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FA_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'fa_agn_name')) AS fa_agn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FA_AGENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FA_AGENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agent_code')) AS fa_agent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_fa_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
