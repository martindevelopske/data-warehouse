-- source: COP.tq_crm.lms_launch_data_25032014  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_code')) AS lad_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_pol_code')) AS lad_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_PROPOSAL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_PROPOSAL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_proposal_no')) AS lad_proposal_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_LOAN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_LOAN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_loan_acc_no')) AS lad_loan_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_CHKOFF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_CHKOFF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_chkoff_agn_code')) AS lad_chkoff_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_AMOUNT_ON'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_AMOUNT_ON'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_amount_on')) AS lad_amount_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_AMOUNT_OFF'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_AMOUNT_OFF'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_amount_off')) AS lad_amount_off,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_PAYROLL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_PAYROLL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_payroll_no')) AS lad_payroll_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_PAYROLL_DEPT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_PAYROLL_DEPT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_payroll_dept_no')) AS lad_payroll_dept_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_ITEM_ACC_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_ITEM_ACC_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_item_acc_code')) AS lad_item_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_ED_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_ED_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_ed_code')) AS lad_ed_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DEDUCTION_MTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DEDUCTION_MTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_deduction_mth')) AS lad_deduction_mth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_prp_code')) AS lad_prp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_status')) AS lad_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_CURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_CURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_current')) AS lad_current,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_YR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAD_YR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lad_yr')) AS lad_yr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_done_by')) AS lad_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_date')) AS lad_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DIGIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DIGIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_digit_code')) AS lad_digit_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_STAFF_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_STAFF_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_staff_level')) AS lad_staff_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_POL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_POL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_pol_status')) AS lad_pol_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_surname')) AS lad_surname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_other_names')) AS lad_other_names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_CLNT_FULL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_CLNT_FULL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_clnt_full_name')) AS lad_clnt_full_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DEPT_ACC_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DEPT_ACC_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_dept_acc_code')) AS lad_dept_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAD_DEPT_DEDUCTION_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAD_DEPT_DEDUCTION_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lad_dept_deduction_code')) AS lad_dept_deduction_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'lms_launch_data_25032014'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
