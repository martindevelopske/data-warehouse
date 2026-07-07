-- source: stg_gin_case_witness  pk: caw_code
SELECT
  caw_code,
  caw_gcc_code,
  caw_ccw_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY caw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_case_witness') }}
ORDER BY caw_code, valid_from
