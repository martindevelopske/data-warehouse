-- source: CRM.tq_crm.tqc_sys_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_code') AS srls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_sys_code') AS srls_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_name') AS srls_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_crt_date') AS srls_crt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_sht_desc') AS srls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_status') AS srls_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_created_by') AS srls_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_authorized_by') AS srls_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_authorized') AS srls_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_visible') AS srls_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_org_code') AS srls_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_edited_by') AS srls_edited_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_created_date') AS srls_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_modified_date') AS srls_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srls_modified_by') AS srls_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
