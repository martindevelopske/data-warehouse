-- source: stg_update_user_org  pk: usr_code
SELECT
  usr_code,
  usr_username,
  usr_email,
  usr_status,
  usr_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_update_user_org') }}
ORDER BY usr_code, valid_from
