-- source: stg_gin_error_logs  pk: el_code
SELECT
  el_code,
  el_error_code,
  el_error_message,
  el_user,
  el_error_date,
  el_pwl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY el_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_error_logs') }}
ORDER BY el_code, valid_from
