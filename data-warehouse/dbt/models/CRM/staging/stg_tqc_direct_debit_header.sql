-- source: CRM.tq_crm.tqc_direct_debit_header  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_code')  AS ddh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_dd_code') AS ddh_dd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_clnt_code') AS ddh_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_clnt_bbr_code') AS ddh_clnt_bbr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_bbr_bnk_code') AS ddh_bbr_bnk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_clnt_sht_desc') AS ddh_clnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_clnt_name') AS ddh_clnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_clnt_bank_acc_no') AS ddh_clnt_bank_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_bbr_branch_name') AS ddh_bbr_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_bbr_sht_desc') AS ddh_bbr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_bbr_ref_code') AS ddh_bbr_ref_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_tot_amt') AS ddh_tot_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_status') AS ddh_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_receipted') AS ddh_receipted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_fail_date') AS ddh_fail_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_fail_updated_by') AS ddh_fail_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_fail_update_date') AS ddh_fail_update_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_fail_remarks') AS ddh_fail_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_relaunch_date') AS ddh_relaunch_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_relaunch_stop_date') AS ddh_relaunch_stop_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_relaunched_by') AS ddh_relaunched_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_relaunch_stoped_by') AS ddh_relaunch_stoped_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_initial_book_date') AS ddh_initial_book_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_prev_ddh_code') AS ddh_prev_ddh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_acc_holder') AS ddh_acc_holder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_amount') AS ddh_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_prod_code') AS ddh_prod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddh_ipol_code') AS ddh_ipol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddh_deduction_date') AS ddh_deduction_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_direct_debit_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
