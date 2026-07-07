-- source: stg_gin_court_case_type_trail  pk: gcctt_code
SELECT
  gcctt_code,
  gcctt_gcc_code,
  gcctt_gcct_code,
  gcctt_wef,
  gcctt_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcctt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_case_type_trail') }}
ORDER BY gcctt_code, valid_from
