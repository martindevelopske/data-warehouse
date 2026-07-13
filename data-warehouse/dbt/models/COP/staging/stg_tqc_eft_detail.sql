-- source: COP.tq_crm.tqc_eft_detail  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ED_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_code')) AS ed_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_EH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ED_EH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_eh_code')) AS ed_eh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_CUST_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_CUST_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_cust_code')) AS ed_cust_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_CUST_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_CUST_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_cust_name')) AS ed_cust_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_BANK_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_BANK_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_bank_code')) AS ed_bank_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_ACNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_ACNT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_acnt_no')) AS ed_acnt_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_CURR_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_CURR_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_curr_code')) AS ed_curr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ED_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_amount')) AS ed_amount,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_PAY_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_PAY_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_pay_dt')) AS ed_pay_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_remark')) AS ed_remark,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_PER_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_PER_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_per_no')) AS ed_per_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_PAYEE_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_PAYEE_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_payee_address')) AS ed_payee_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_PAYEE_ADDRESS_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_PAYEE_ADDRESS_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_payee_address_2')) AS ed_payee_address_2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_eft_detail'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
