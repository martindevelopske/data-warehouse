-- source: stg_gin_workmens_dets  pk: wod_code
SELECT
  wod_code,
  wod_emp_desc,
  wod_nof_emp,
  wod_cash,
  wod_oth_allowance,
  wod_mille_rate,
  wod_premium,
  wod_classfication_no,
  wod_nof_acc,
  wod_wage_paid,
  wod_claims_paid,
  wod_nof_clm_paid,
  wod_claims_os,
  wod_nof_claim_os,
  wod_year,
  wod_liab_limit,
  wod_limit_type,
  wod_ipp_code,
  wod_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmens_dets') }}
ORDER BY wod_code, valid_from
