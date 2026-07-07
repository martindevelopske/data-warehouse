-- source: stg_gin_quot_rejections  pk: gqr_code
SELECT
  gqr_code,
  gqr_quot_code,
  gqr_rfrj_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gqr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_rejections') }}
ORDER BY gqr_code, valid_from
