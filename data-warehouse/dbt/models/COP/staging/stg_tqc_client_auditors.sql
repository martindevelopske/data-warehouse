-- source: COP.tq_crm.tqc_client_auditors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTAUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_code')) AS clntaud_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTAUD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_clnt_code')) AS clntaud_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTAUD_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntaud_year')) AS clntaud_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTAUD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_name')) AS clntaud_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTAUD_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_qualifications')) AS clntaud_qualifications,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTAUD_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_telephone')) AS clntaud_telephone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTAUD_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTAUD_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntaud_designation')) AS clntaud_designation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_auditors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
