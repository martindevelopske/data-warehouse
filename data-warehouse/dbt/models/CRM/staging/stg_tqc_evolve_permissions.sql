-- source: CRM.tq_crm.tqc_evolve_permissions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_id')     AS ep_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_sht_desc') AS ep_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_desc')  AS ep_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_parent_id') AS ep_parent_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_is_sensitive') AS ep_is_sensitive,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_created_by') AS ep_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_created_at') AS ep_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_updated_by') AS ep_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ep_updated_at') AS ep_updated_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_evolve_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
