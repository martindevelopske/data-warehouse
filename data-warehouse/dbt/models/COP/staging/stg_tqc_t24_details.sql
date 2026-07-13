-- source: COP.tq_crm.tqc_t24_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TDLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdls_code')) AS tdls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_url')) AS tdls_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_NEW_DETAILS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_NEW_DETAILS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_new_details')) AS tdls_new_details,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_COMPANY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_COMPANY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_company_id')) AS tdls_company_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_username')) AS tdls_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_password')) AS tdls_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_DEFAULT_SEARCH_COLUMN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_DEFAULT_SEARCH_COLUMN'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_default_search_column')) AS tdls_default_search_column,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQLS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQLS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqls_status')) AS tqls_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_SOAP_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_SOAP_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_soap_data')) AS tdls_soap_data,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_CORP_SOAP_REQUEST'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_CORP_SOAP_REQUEST'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_corp_soap_request')) AS tdls_corp_soap_request,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDLS_SEARCH_COLUMN2'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDLS_SEARCH_COLUMN2'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdls_search_column2')) AS tdls_search_column2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_t24_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
