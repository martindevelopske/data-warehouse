-- source: stg_evt_outstanding  pk: node_name
SELECT
  node_name,
  agent_id,
  severity,
  object_name,
  occur_date,
  event_name,
  message,
  acknowledged,
  ack_comments,
  notify_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY node_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_outstanding') }}
ORDER BY node_name, valid_from
