-- source: CRM.tq_crm.hte_tqc_departments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_code')  AS dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_created_date') AS dep_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_modified_date') AS dep_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_org_code') AS dep_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_wef')  AS dep_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_wet')  AS dep_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_created_by') AS dep_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_modified_by') AS dep_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_name') AS dep_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dep_sht_desc') AS dep_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
