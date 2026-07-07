-- source: stg_gis_user_logon  pk: ua_session_id
SELECT
  ua_session_id,
  ua_usr_id,
  ua_logon_dt,
  ua_logout_dt,
  ua_usr_orgnl_pwd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ua_session_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gis_user_logon') }}
ORDER BY ua_session_id, valid_from
