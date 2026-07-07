-- source: stg_gin_web_notifications  pk: not_code
SELECT
  not_code,
  not_clnt_code,
  not_subject,
  not_mode,
  not_message,
  not_ref_no,
  not_delivered,
  not_read,
  not_date_created,
  not_date_sent,
  not_date_read,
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
FROM {{ ref('stg_gin_web_notifications') }}
ORDER BY not_code, valid_from
