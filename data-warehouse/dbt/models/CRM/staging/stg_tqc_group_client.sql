-- source: CRM.tq_crm.tqc_group_client  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')  AS grp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name') AS grp_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_minimum') AS grp_minimum,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_maximum') AS grp_maximum,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_group_client'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
