-- source: COP.tq_crm.tqc_group_category_users  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtusr_code')) AS gtusr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTUSR_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTUSR_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtusr_grpt_usr_code')) AS gtusr_grpt_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTUSER_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTUSER_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtuser_usr_code')) AS gtuser_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTUSR_TEAM_LEADER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GTUSR_TEAM_LEADER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gtusr_team_leader')) AS gtusr_team_leader,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_group_category_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
