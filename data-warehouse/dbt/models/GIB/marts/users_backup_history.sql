-- source: stg_users_backup  pk: usr_id
SELECT
  usr_id,
  usr_name,
  usr_last_date,
  usr_dt_created,
  usr_status,
  usr_pwd,
  usr_email,
  usr_ranking_official,
  usr_dept_code,
  usr_personel_rank,
  usr_sign,
  usr_pwd_changed,
  usr_pwd_reset,
  usr_login_attempts,
  usr_ref,
  usr_wef,
  usr_wet,
  usr_staffno,
  usr_modified_by,
  usr_modified_date,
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
FROM {{ ref('stg_users_backup') }}
ORDER BY usr_id, valid_from
