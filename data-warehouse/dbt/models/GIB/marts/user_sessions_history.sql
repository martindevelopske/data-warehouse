-- source: stg_user_sessions  pk: session_id
SELECT
  session_id,
  username,
  user_code,
  last_login,
  login_date,
  expires_at,
  created_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY session_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_user_sessions') }}
ORDER BY session_id, valid_from
