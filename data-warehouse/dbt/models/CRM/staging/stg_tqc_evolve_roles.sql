-- source: CRM.tq_crm.tqc_evolve_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'er_id')     AS er_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_name')  AS er_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'er_dep_code') AS er_dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_status') AS er_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_desc')  AS er_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_created_by') AS er_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_created_at') AS er_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_updated_by') AS er_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_updated_at') AS er_updated_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_type')  AS er_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'er_sht_desc') AS er_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_evolve_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
