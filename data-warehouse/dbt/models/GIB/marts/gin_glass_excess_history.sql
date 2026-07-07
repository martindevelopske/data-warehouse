-- source: stg_gin_glass_excess  pk: glse_code
SELECT
  glse_code,
  glse_ipu_code,
  glse_excess_amt,
  glse_excess_minimum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY glse_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_glass_excess') }}
ORDER BY glse_code, valid_from
