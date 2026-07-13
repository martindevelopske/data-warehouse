-- source: COP.tq_crm.client_dataload  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_code')) AS client_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_name')) AS client_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_dob')) AS client_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address')) AS physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address')) AS postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'country')) AS country,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TELEPHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TELEPHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'telephone_no')) AS telephone_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'fax')) AS fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gender')) AS gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'occupation')) AS occupation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')) AS id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')) AS pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_bank_name')) AS client_bank_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BANK_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'BANK_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'bank_branch')) AS bank_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BANK_ACCT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BANK_ACCT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bank_acct_no')) AS bank_acct_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'email')) AS email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'town')) AS town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PASSPORT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PASSPORT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'passport_no')) AS passport_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREDIT_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREDIT_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'credit_allowed')) AS credit_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'credit_limit')) AS credit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MARITAL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'MARITAL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'marital_status')) AS marital_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'comm_mode')) AS comm_mode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PAYMENT_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PAYMENT_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'payment_mode')) AS payment_mode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_type')) AS client_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_title')) AS client_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRANCH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRANCH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'branch_code')) AS branch_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'client_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
