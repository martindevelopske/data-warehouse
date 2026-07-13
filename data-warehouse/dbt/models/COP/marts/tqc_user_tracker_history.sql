-- source: stg_tqc_user_tracker  pk: tracker_id
SELECT
  tracker_id,
  username,
  time,
  updated_by,
  db_user,
  current_schema,
  os_user,
  host,
  module,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tracker_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_tracker') }}
ORDER BY tracker_id, valid_from
