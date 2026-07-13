-- source: COP.tq_crm.tqc_banks_30012019  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_code')) AS bnk_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_bank_name')) AS bnk_bank_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_remarks')) AS bnk_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_sht_desc')) AS bnk_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_DDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_DDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_ddr_code')) AS bnk_ddr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_FORMAT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_FORMAT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_format_desc')) AS dd_format_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_FORWARDING_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_FORWARDING_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_forwarding_bnk_code')) AS bnk_forwarding_bnk_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_kba_code')) AS bnk_kba_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_DD_FORMAT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_DD_FORMAT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_dd_format')) AS bnk_dd_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_EFT_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_EFT_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_eft_supported')) AS bnk_eft_supported,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_NEGOTIATED_BANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_NEGOTIATED_BANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_negotiated_bank')) AS bnk_negotiated_bank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ADMINISTRATION_CHARGE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ADMINISTRATION_CHARGE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_administration_charge')) AS bnk_administration_charge,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no')) AS bnk_accnt_digit_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_CLASS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_CLASS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_class_type')) AS bnk_class_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_LOGO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_LOGO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_logo')) AS bnk_logo,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no_2')) AS bnk_accnt_digit_no_2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO_3'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ACCNT_DIGIT_NO_3'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no_3')) AS bnk_accnt_digit_no_3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_DD_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_DD_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_dd_supported')) AS bnk_dd_supported,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_wef')) AS bnk_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_wet')) AS bnk_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNK_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_status')) AS bnk_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ACC_MAX_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ACC_MAX_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_acc_max_no')) AS bnk_acc_max_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ACC_MIN_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ACC_MIN_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_acc_min_no')) AS bnk_acc_min_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_cou_code')) AS bnk_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_org_code')) AS bnk_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_DDI_CHARGE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_DDI_CHARGE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_ddi_charge')) AS bnk_ddi_charge,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNK_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNK_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_parent_code')) AS bnk_parent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_banks_30012019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
