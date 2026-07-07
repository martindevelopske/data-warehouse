-- source: CRM.tq_crm.tqc_client_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnty_code') AS clnty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_clnt_type') AS clnty_clnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_category') AS clnty_category,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_type') AS clnty_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_person') AS clnty_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_desc') AS clnty_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_clnt_default') AS clnty_clnt_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_created_by') AS clnty_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_created_date') AS clnty_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_modified_by') AS clnty_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_modified_date') AS clnty_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnty_org_code') AS clnty_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
