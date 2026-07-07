-- source: stg_gin_motor_limit_of_liability  pk: mll_code
SELECT
  mll_code,
  mll_ipu_code,
  mll_limit_desc,
  mll_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mll_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_limit_of_liability') }}
ORDER BY mll_code, valid_from
