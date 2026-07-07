-- source: CRM.tq_crm.tqc_eft_detail  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_code')   AS ed_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_eh_code') AS ed_eh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_cust_code') AS ed_cust_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_cust_name') AS ed_cust_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_bank_code') AS ed_bank_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_acnt_no') AS ed_acnt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_curr_code') AS ed_curr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_amount') AS ed_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_pay_dt') AS ed_pay_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_remark') AS ed_remark,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_per_no') AS ed_per_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_payee_address') AS ed_payee_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_payee_address_2') AS ed_payee_address_2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_eft_detail'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
