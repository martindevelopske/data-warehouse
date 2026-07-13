-- source: COP.tq_crm.hte_tqc_group_users  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_code')) AS gusr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GUSR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_date')) AS gusr_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GUSR_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_grp_usr_code')) AS gusr_grp_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GUSR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_date')) AS gusr_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GUSR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_usr_code')) AS gusr_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name')) AS grp_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'GUSR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_by')) AS gusr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'GUSR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_by')) AS gusr_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GUSR_TEAM_LEADER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GUSR_TEAM_LEADER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_team_leader')) AS gusr_team_leader,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_group_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
