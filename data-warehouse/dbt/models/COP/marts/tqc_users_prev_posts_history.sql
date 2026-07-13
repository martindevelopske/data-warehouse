-- source: stg_tqc_users_prev_posts  pk: usrpp_code
SELECT
  usrpp_code,
  usrpp_sys_code,
  usrpp_spost_code,
  usrpp_wef,
  usrpp_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrpp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_users_prev_posts') }}
ORDER BY usrpp_code, valid_from
