-- source: stg_evt_registry_backlog  pk: appid
SELECT
  appid,
  event_name,
  system_name,
  node_name,
  occur_date,
  severity,
  chunk_seq_number,
  message,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY appid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_registry_backlog') }}
ORDER BY appid, valid_from
