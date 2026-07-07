-- source: CRM.tq_crm.lms_launch_data_25032014  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_code')  AS lad_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_pol_code') AS lad_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_proposal_no') AS lad_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_loan_acc_no') AS lad_loan_acc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_chkoff_agn_code') AS lad_chkoff_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_amount_on') AS lad_amount_on,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_amount_off') AS lad_amount_off,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_payroll_no') AS lad_payroll_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_payroll_dept_no') AS lad_payroll_dept_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_item_acc_code') AS lad_item_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_ed_code') AS lad_ed_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_deduction_mth') AS lad_deduction_mth,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_prp_code') AS lad_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_status') AS lad_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_current') AS lad_current,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_yr')    AS lad_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_done_by') AS lad_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_date') AS lad_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_digit_code') AS lad_digit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_staff_level') AS lad_staff_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_pol_status') AS lad_pol_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_surname') AS lad_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_other_names') AS lad_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_clnt_full_name') AS lad_clnt_full_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_dept_acc_code') AS lad_dept_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lad_dept_deduction_code') AS lad_dept_deduction_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'lms_launch_data_25032014'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
