-- source: stg_gin_court_case_defendants  pk: gccd_code
SELECT
  gccd_code,
  gccd_gcc_code,
  gccd_clnt_code,
  gccd_insured_remarks,
  gccd_cdr_code,
  gccd_driver_remarks,
  gccd_insured,
  gccd_driver,
  gccd_defendant_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gccd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_case_defendants') }}
ORDER BY gccd_code, valid_from
