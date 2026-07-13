-- source: COP.tq_crm.tqc_agencies_temp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code')) AS agnl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no')) AS agnl_agn_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_account_type')) AS agnl_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_name')) AS agnl_agn_acc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_physical_address')) AS agnl_agn_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_postal_address')) AS agnl_agn_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_TWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_TWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_twn_name')) AS agnl_agn_twn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_reg_code')) AS agnl_agn_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_contact_person')) AS agnl_agn_contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_TEL1'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_TEL1'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_tel1')) AS agnl_agn_tel1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_fax')) AS agnl_agn_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address')) AS agnl_agn_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_date_created')) AS agnl_agn_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CHECK_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CHECK_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_check_date')) AS agnl_agn_check_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_loaded')) AS agnl_loaded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_branch_name')) AS agnl_agn_branch_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_pin')) AS agnl_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_BANK_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_BANK_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_bank_branch')) AS agnl_bank_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_bank_acc_no')) AS agnl_bank_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_SMS_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_SMS_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_sms_no')) AS agnl_sms_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_channel')) AS agnl_channel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_sht_desc')) AS agnl_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_act_code')) AS agnl_agn_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_MANAGER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_MANAGER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_account_manager')) AS agnl_account_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACCM_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_ACCM_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_accm_acc_no')) AS agnl_accm_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agencies_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
