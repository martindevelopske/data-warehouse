-- source: COP.tq_crm.tqc_client_ownership_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_code')) AS own_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OWN_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_tpa_code')) AS own_tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_id_number')) AS own_id_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_name')) AS own_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_CONTACT_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_CONTACT_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_contact_person_phone')) AS own_contact_person_phone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_PERCENT_OWNERSHIP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OWN_PERCENT_OWNERSHIP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_percent_ownership')) AS own_percent_ownership,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_created_by')) AS own_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_created_date')) AS own_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_modified_by')) AS own_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'own_modified_date')) AS own_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_ownership_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
