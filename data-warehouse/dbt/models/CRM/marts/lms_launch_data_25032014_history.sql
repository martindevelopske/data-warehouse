-- source: stg_lms_launch_data_25032014  pk: lad_code
SELECT
  lad_code,
  lad_pol_code,
  lad_proposal_no,
  lad_loan_acc_no,
  lad_chkoff_agn_code,
  lad_amount_on,
  lad_amount_off,
  lad_payroll_no,
  lad_payroll_dept_no,
  lad_item_acc_code,
  lad_ed_code,
  lad_deduction_mth,
  lad_prp_code,
  lad_status,
  lad_current,
  lad_yr,
  lad_done_by,
  lad_date,
  lad_digit_code,
  lad_staff_level,
  lad_pol_status,
  lad_surname,
  lad_other_names,
  lad_clnt_full_name,
  lad_dept_acc_code,
  lad_dept_deduction_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_lms_launch_data_25032014') }}
ORDER BY lad_code, valid_from
