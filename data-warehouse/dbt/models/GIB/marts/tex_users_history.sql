-- source: stg_tex_users  pk: usr_id
SELECT
  usr_id,
  usr_approved,
  usr_client_id,
  usr_date_registered,
  usr_date_status_changed,
  usr_email,
  usr_change_pwd,
  usr_is_admin,
  usr_is_super_admin,
  usr_last_login,
  usr_last_chng_date,
  usr_locked,
  usr_name,
  usr_password,
  usr_retry_count,
  usr_username,
  usr_organization_id,
  usr_relationship_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_users') }}
ORDER BY usr_id, valid_from
