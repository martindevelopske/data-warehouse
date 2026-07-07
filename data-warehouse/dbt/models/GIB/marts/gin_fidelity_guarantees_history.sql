-- source: stg_gin_fidelity_guarantees  pk: fdg_code
SELECT
  fdg_code,
  fdg_no_deps,
  fdg_dob,
  fdg_address,
  fdg_prev_address,
  fdg_marital_status,
  fdg_employee_surname,
  fdg_employee_other_name,
  fdg_security_req,
  fdg_prems_paid_by,
  fdg_date_employed,
  fdg_salary,
  fdg_deductions,
  fdg_other_income,
  fdg_part_time,
  fdg_references,
  fdg_other_business,
  fdg_prd_years,
  fdg_adrress,
  fdg_nature_business,
  fdg_refer_business,
  fdg_bankrupt,
  fdg_terminated,
  fdg_agency_deprived,
  fdg_surety,
  fdg_debts_liabilities,
  fdg_id,
  fdg_ipp_code,
  fdg_ipu_code,
  fdg_surname,
  fdg_other_names,
  fdg_employer_details,
  fdg_guarantee,
  fdg_maiden_name,
  fdg_occupation,
  fdg_sum_insured,
  fdg_fgcs_code,
  fdg_itemno,
  fdg_aggregate_amt,
  fdg_qr_code,
  fdg_qsr_code,
  fdg_est_emp_no,
  fdg_one_carrying,
  fdg_est_annual_carry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fdg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fidelity_guarantees') }}
ORDER BY fdg_code, valid_from
