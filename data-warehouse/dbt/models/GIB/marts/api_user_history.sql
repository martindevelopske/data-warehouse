-- source: stg_api_user  pk: id
SELECT
  id,
  account_expired,
  account_locked,
  credentials_expired,
  enabled,
  password,
  user_name,
  usr_retry_count,
  usr_id,
  usr_name,
  usr_last_login,
  usr_locked,
  usr_email,
  usr_date_status_changed,
  usr_is_admin,
  usr_change_pwd,
  usr_last_chng_date,
  usr_approved,
  usr_date_registered,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_user') }}
ORDER BY id, valid_from
