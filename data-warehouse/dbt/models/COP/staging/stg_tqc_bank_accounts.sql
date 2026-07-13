-- source: COP.tq_crm.tqc_bank_accounts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_code')) AS bact_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_name')) AS bact_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_no')) AS bact_account_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BACT_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_bbr_code')) AS bact_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_CELL_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_CELL_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_cell_nos')) AS bact_cell_nos,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_TEL_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_TEL_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_tel_nos')) AS bact_tel_nos,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_type')) AS bact_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_default')) AS bact_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BACT_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_cur_code')) AS bact_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BACT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bact_acc_code')) AS bact_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_OFFICER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_ACCOUNT_OFFICER'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_account_officer')) AS bact_account_officer,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_IBAN'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_IBAN'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_iban')) AS bact_iban,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_status')) AS bact_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_BVN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_BVN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_bvn_no')) AS bact_bvn_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_wef_date')) AS bact_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BACT_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BACT_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bact_wet_date')) AS bact_wet_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bank_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
