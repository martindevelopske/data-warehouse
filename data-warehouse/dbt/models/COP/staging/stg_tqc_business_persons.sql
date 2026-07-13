-- source: COP.tq_crm.tqc_business_persons  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_code')) AS bpn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_id_no')) AS bpn_id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_address')) AS bpn_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_tel')) AS bpn_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_mobile_no')) AS bpn_mobile_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_email')) AS bpn_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_type')) AS bpn_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_zip')) AS bpn_zip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_town')) AS bpn_town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_cou_code')) AS bpn_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_name')) AS bpn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_pin')) AS bpn_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_bbr_code')) AS bpn_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_bank_acc_no')) AS bpn_bank_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_BBR_SWIFT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_BBR_SWIFT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_bbr_swift_code')) AS bpn_bbr_swift_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_REG_CLMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_REG_CLMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_reg_clmt_code')) AS bpn_reg_clmt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_PAYEE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_PAYEE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_payee_type')) AS bpn_payee_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_clnt_code')) AS bpn_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_spr_code')) AS bpn_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_agn_code')) AS bpn_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_ACTIVITY_SHARE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_ACTIVITY_SHARE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_activity_share')) AS bpn_activity_share,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_pol_batch_no')) AS bpn_pol_batch_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_CLD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BPN_CLD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_cld_code')) AS bpn_cld_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_created_by')) AS bpn_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_created_date')) AS bpn_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_modified_by')) AS bpn_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BPN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BPN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_modified_date')) AS bpn_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_business_persons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
