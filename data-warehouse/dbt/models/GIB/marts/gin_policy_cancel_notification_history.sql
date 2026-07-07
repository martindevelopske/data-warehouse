-- source: stg_gin_policy_cancel_notification  pk: pol_can_notif_code
SELECT
  pol_can_notif_code,
  pol_can_notif_user,
  pol_canc_notif_batch_no,
  pol_canc_notif_sent,
  pol_canc_notif_sent_date,
  pol_can_notif_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_can_notif_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_cancel_notification') }}
ORDER BY pol_can_notif_code, valid_from
