-- source: stg_gin_notification_recipients  pk: not_rec_code
SELECT
  not_rec_code,
  not_rec_not_code,
  not_rec_email_sms,
  not_rec_recipient,
  not_rec_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY not_rec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notification_recipients') }}
ORDER BY not_rec_code, valid_from
