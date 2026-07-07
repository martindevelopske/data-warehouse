-- source: stg_gin_scrn_schedule_lovs  pk: gssl_code
SELECT
  gssl_code,
  gssl_dsl_code,
  gssl_query,
  gssl_ref_col,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gssl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scrn_schedule_lovs') }}
ORDER BY gssl_code, valid_from
