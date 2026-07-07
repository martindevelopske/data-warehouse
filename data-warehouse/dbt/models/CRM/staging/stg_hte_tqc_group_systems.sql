-- source: CRM.tq_crm.hte_tqc_group_systems  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_date') AS created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_code') AS grpsys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_org_grp_code') AS grpsys_org_grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_sys_code') AS grpsys_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_wef') AS grpsys_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_wet') AS grpsys_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date') AS modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_status') AS grpsys_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by') AS modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_group_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
