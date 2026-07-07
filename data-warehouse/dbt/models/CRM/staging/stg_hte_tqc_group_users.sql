-- source: CRM.tq_crm.hte_tqc_group_users  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_code') AS gusr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_date') AS gusr_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_grp_usr_code') AS gusr_grp_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_date') AS gusr_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusr_usr_code') AS gusr_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name') AS grp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_created_by') AS gusr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_modified_by') AS gusr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gusr_team_leader') AS gusr_team_leader,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_group_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
