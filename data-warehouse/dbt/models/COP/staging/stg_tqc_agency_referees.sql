-- source: COP.tq_crm.tqc_agency_referees  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREF_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_code')) AS aref_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_name')) AS aref_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_physical_address')) AS aref_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_postal_address')) AS aref_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREF_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_twn_code')) AS aref_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREF_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_cou_code')) AS aref_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_email_address')) AS aref_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_tel')) AS aref_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_id_no')) AS aref_id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_agn_code')) AS aref_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_AGAT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_AGAT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_agat_id')) AS aref_agat_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_PREFERRED_COMM_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_PREFERRED_COMM_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_preferred_comm_channel')) AS aref_preferred_comm_channel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aref_status')) AS aref_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_referees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
