-- source: CRM.tq_crm.tqc_client_auditors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_code') AS clntaud_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_clnt_code') AS clntaud_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_year') AS clntaud_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_name') AS clntaud_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_qualifications') AS clntaud_qualifications,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_telephone') AS clntaud_telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_designation') AS clntaud_designation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_auditors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
