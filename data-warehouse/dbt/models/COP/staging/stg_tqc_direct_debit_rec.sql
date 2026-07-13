-- source: COP.tq_crm.tqc_direct_debit_rec  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDD_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DDD_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddd_amount')) AS ddd_amount,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDH_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDH_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_bbr_sht_desc')) AS ddh_bbr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDH_CLNT_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDH_CLNT_BANK_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_clnt_bank_acc_no')) AS ddh_clnt_bank_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_bbr_sht_desc')) AS dd_bbr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_acc_no')) AS dd_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_POLICIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_POLICIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_policies')) AS dd_policies,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDH_ACC_HOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDH_ACC_HOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_acc_holder')) AS ddh_acc_holder,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_code')) AS dd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_BOOK_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_BOOK_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_book_date')) AS dd_book_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_GEN_DATE_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DD_GEN_DATE_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_gen_date_value')) AS dd_gen_date_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_direct_debit_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
