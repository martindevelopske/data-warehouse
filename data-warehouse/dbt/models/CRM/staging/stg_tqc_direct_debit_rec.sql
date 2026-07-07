-- source: CRM.tq_crm.tqc_direct_debit_rec  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddd_amount') AS ddd_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_bbr_sht_desc') AS ddh_bbr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_clnt_bank_acc_no') AS ddh_clnt_bank_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_bbr_sht_desc') AS dd_bbr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_acc_no') AS dd_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_policies') AS dd_policies,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_acc_holder') AS ddh_acc_holder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_code')   AS dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_book_date') AS dd_book_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_gen_date_value') AS dd_gen_date_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_direct_debit_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
