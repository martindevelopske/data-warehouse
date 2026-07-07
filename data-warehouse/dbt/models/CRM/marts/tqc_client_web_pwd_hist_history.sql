-- source: stg_tqc_client_web_pwd_hist  pk: cwwph_code
SELECT
  cwwph_code,
  cwwph_acwa_code,
  cwwph_acwa_username,
  cwwph_pwd,
  cwwph_pwd_change_dt,
  acwa_pwd_change_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cwwph_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_web_pwd_hist') }}
ORDER BY cwwph_code, valid_from
