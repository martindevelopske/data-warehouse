-- source: stg_gin_emp_liab_comm_sch2  pk: els_code
SELECT
  els_code,
  els_ipu_code,
  els_occupation,
  els_no_emp,
  els_est_tot_sal,
  els_itemno,
  els_elc_code,
  els_qr_code,
  els_qsr_code,
  els_no_of_per_covrd,
  els_dob,
  els_job_description,
  els_ins_age,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY els_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_emp_liab_comm_sch2') }}
ORDER BY els_code, valid_from
