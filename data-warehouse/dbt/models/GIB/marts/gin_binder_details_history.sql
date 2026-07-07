-- source: stg_gin_binder_details  pk: db_code
SELECT
  db_code,
  db_bind_code,
  db_scl_code,
  db_max_limit,
  db_new_scl_code,
  db_min_prem_limit,
  db_covt_code,
  db_bo_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY db_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_binder_details') }}
ORDER BY db_code, valid_from
