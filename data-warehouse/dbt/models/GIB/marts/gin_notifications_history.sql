-- source: stg_gin_notifications  pk: not_code
SELECT
  not_code,
  not_name,
  not_description,
  not_module,
  not_process,
  not_email_status,
  not_sms_status,
  not_duration,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY not_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notifications') }}
ORDER BY not_code, valid_from
