-- source: stg_gin_notification_processes  pk: not_pro_code
SELECT
  not_pro_code,
  not_pro_desc,
  not_pro_module,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY not_pro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notification_processes') }}
ORDER BY not_pro_code, valid_from
