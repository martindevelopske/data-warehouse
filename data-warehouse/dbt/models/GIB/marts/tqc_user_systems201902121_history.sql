-- source: stg_tqc_user_systems201902121  pk: usys_code
SELECT
  usys_code,
  usys_usr_code,
  usys_sys_code,
  usys_wef,
  usys_wet,
  usys_spost_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_systems201902121') }}
ORDER BY usys_code, valid_from
