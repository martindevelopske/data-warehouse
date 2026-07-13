-- source: COP.tq_crm.tqc_client_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_code')) AS tcb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCB_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_clnt_code')) AS tcb_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_sht_desc')) AS tcb_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_name')) AS tcb_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCB_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_cou_code')) AS tcb_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCB_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_sts_code')) AS tcb_sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCB_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_twn_code')) AS tcb_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_physical_address')) AS tcb_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_postal_address')) AS tcb_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_postal_code')) AS tcb_postal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_email')) AS tcb_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_LANDLINE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_LANDLINE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_landline_number')) AS tcb_landline_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCB_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCB_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_phone_number')) AS tcb_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
