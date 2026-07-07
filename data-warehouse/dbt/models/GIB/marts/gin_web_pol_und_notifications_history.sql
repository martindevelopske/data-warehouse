-- source: stg_gin_web_pol_und_notifications  pk: pol_notification_code
SELECT
  pol_notification_code,
  pol_notification_batch_number,
  pol_notification_policy_number,
  pol_notification_sent,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_notification_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_pol_und_notifications') }}
ORDER BY pol_notification_code, valid_from
