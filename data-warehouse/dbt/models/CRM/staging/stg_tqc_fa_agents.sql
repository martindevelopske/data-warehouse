-- source: CRM.tq_crm.tqc_fa_agents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agn_code') AS fa_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agn_org_code') AS fa_agn_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fa_agn_sht_desc') AS fa_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_team_code') AS fa_team_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fa_agn_name') AS fa_agn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fa_agent_code') AS fa_agent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_fa_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
