-- source: COP.tq_crm.tqc_sub_agencies  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsa_code')) AS tsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_name')) AS tsa_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_location')) AS tsa_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_contact_person')) AS tsa_contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_address')) AS tsa_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_tel_no')) AS tsa_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_status')) AS tsa_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsa_agn_code')) AS tsa_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sub_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
