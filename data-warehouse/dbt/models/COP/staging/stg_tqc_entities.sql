-- source: COP.tq_crm.tqc_entities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_code')) AS ent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_sht_desc')) AS ent_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_name')) AS ent_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_physical_address')) AS ent_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_postal_address')) AS ent_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_twn_code')) AS ent_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_cou_code')) AS ent_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_email_address')) AS ent_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_fax')) AS ent_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_status')) AS ent_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_bbr_code')) AS ent_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_bank_acc_no')) AS ent_bank_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_zip')) AS ent_zip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_sms_tel')) AS ent_sms_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_created_by')) AS ent_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_date_created')) AS ent_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_pin')) AS ent_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_TEL1'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_TEL1'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_tel1')) AS ent_tel1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_acc_no')) AS ent_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_STATUS_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_STATUS_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_status_remarks')) AS ent_status_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_brn_code')) AS ent_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_id_no')) AS ent_id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_TEL2'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_TEL2'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_tel2')) AS ent_tel2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENT_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_sec_code')) AS ent_sec_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_RUNOFF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_RUNOFF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_runoff')) AS ent_runoff,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_OLD_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_OLD_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_old_acc_no')) AS ent_old_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_title')) AS ent_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_wef')) AS ent_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_wet')) AS ent_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENT_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENT_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ent_contact_person')) AS ent_contact_person,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_entities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
