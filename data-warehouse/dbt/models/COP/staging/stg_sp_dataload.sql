-- source: COP.tq_crm.sp_dataload  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'name')) AS name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'status')) AS status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'dob')) AS dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'contact_person')) AS contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address')) AS physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address')) AS postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tel_no')) AS tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'fax')) AS fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gender')) AS gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')) AS pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'email')) AS email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'town')) AS town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'country')) AS country,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')) AS id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'account_type')) AS account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'postal_code')) AS postal_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'sp_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
