-- source: stg_gin_emp_liab_comm_sch1_1  pk: elc_code
SELECT
  elc_code,
  elc_pol_batch_no,
  elc_geog,
  elc_person_lim_liability,
  elc_occur_lim_liability,
  elc_yr_lim_liability,
  elc_deductibles,
  elc_ipu_code,
  elc_category,
  elc_deductible_yn,
  elc_itemno,
  elc_qr_code,
  elc_qsr_code,
  elc_compens_specified,
  elc_compens_unspecified,
  elc_subcontr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY elc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_emp_liab_comm_sch1_1') }}
ORDER BY elc_code, valid_from
