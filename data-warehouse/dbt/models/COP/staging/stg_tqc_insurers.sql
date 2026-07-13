-- source: COP.tq_crm.tqc_insurers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ins_code')) AS ins_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_sht_desc')) AS ins_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_name')) AS ins_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_IRA_LICENSE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_IRA_LICENSE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_ira_license_no')) AS ins_ira_license_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_pin_no')) AS ins_pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_reg_no')) AS ins_reg_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_email')) AS ins_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_phone_no')) AS ins_phone_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_PHYSICAL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_PHYSICAL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_physical_addr')) AS ins_physical_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_status')) AS ins_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_created_by')) AS ins_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_created_date')) AS ins_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_modified_by')) AS ins_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'INS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ins_modified_date')) AS ins_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_insurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
