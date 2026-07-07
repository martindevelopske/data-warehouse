-- source: stg_gin_accts_grps_auth_hist  pk: gggaph_code
SELECT
  gggaph_code,
  gggaph_gggap_code,
  ggaph_sht_desc,
  gggaph_usr_username,
  gggaph_auth_change_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gggaph_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accts_grps_auth_hist') }}
ORDER BY gggaph_code, valid_from
