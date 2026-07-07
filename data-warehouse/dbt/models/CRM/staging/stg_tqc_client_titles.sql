-- source: CRM.tq_crm.tqc_client_titles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_code')  AS clt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_sht_desc') AS clt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_desc') AS clnt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_gender') AS clt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_fetched_from_aims') AS clt_fetched_from_aims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_org_code') AS clt_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_modified_date') AS clt_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_modified_by') AS clt_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_created_date') AS clt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_created_by') AS clt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_date') AS created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by') AS modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date') AS modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_titles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
