-- source: stg_xmlp_sched_subscription  pk: subscription_id
SELECT
  subscription_id,
  last_updated,
  created,
  notification_destination,
  notification_type,
  subscriber,
  job_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY subscription_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_xmlp_sched_subscription') }}
ORDER BY subscription_id, valid_from
