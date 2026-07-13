-- source: COP.tq_crm.fms_sl_acct_master  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_code')) AS sam_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_sht_desc')) AS sam_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_name')) AS sam_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_org_code')) AS sam_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_ACC_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_ACC_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_acc_number')) AS sam_acc_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_tel_no')) AS sam_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_postal_address')) AS sam_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_physical_address')) AS sam_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_email')) AS sam_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_pin_no')) AS sam_pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_VAT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_VAT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_no')) AS sam_vat_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAM_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_bbr_code')) AS sam_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_BNK_ACCOUNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_BNK_ACCOUNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_bnk_account_no')) AS sam_bnk_account_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_active')) AS sam_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_PAYMENT_METHOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_PAYMENT_METHOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_payment_method')) AS sam_payment_method,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_STAFF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_STAFF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_staff_no')) AS sam_staff_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_WH_TAX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAM_WH_TAX_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_wh_tax_rate')) AS sam_wh_tax_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_WH_VAT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAM_WH_VAT_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_wh_vat_rate')) AS sam_wh_vat_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_VAT_APPLICABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_VAT_APPLICABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_applicable')) AS sam_vat_applicable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_VAT_APPLICABLE_ACCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_VAT_APPLICABLE_ACCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_applicable_acct')) AS sam_vat_applicable_acct,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_FOREIGN'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_FOREIGN'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_foreign')) AS sam_foreign,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_WHT_APPLICABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_WHT_APPLICABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_wht_applicable')) AS sam_wht_applicable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_WHT_APPLICABLE_ACCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_WHT_APPLICABLE_ACCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_wht_applicable_acct')) AS sam_wht_applicable_acct,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAM_RLTD_PRTY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAM_RLTD_PRTY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sam_rltd_prty')) AS sam_rltd_prty,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'fms_sl_acct_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
