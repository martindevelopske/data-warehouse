-- source: stg_tqc_user_v6_auth_updates  pk: uvau_code
SELECT
  uvau_code,
  uvau_email,
  uvau_pwd_encypt,
  uvau_entity_type,
  uvau_user_name,
  uvau_pwd,
  uvau_status,
  uvau_tel,
  uvau_usr_code,
  uvau_username,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uvau_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_v6_auth_updates') }}
ORDER BY uvau_code, valid_from
