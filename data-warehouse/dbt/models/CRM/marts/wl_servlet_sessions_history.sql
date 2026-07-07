-- source: stg_wl_servlet_sessions  pk: wl_id
SELECT
  wl_id,
  wl_context_path,
  wl_is_new,
  wl_create_time,
  wl_is_valid,
  wl_session_values,
  wl_access_time,
  wl_max_inactive_interval,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wl_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_wl_servlet_sessions') }}
ORDER BY wl_id, valid_from
