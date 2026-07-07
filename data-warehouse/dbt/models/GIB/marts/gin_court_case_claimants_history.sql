-- source: stg_gin_court_case_claimants  pk: gccc_code
SELECT
  gccc_code,
  gccc_gcc_code,
  gccc_date,
  gccc_reg_clmt_code,
  gcc_clmt_name,
  gccc_clmt_name,
  gccc_advocate_handling,
  gccc_advocate_address,
  gccc_cld_code,
  gcc_clmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gccc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_case_claimants') }}
ORDER BY gccc_code, valid_from
