-- source: CRM.tq_crm.tqc_group_users  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_code') AS gusr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_grp_usr_code') AS gusr_grp_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_usr_code') AS gusr_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name') AS grp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_team_leader') AS gusr_team_leader,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_date') AS gusr_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_by') AS gusr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_by') AS gusr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_date') AS gusr_created_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_group_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
