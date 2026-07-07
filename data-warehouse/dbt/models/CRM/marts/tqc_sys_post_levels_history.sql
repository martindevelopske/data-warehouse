-- source: stg_tqc_sys_post_levels  pk: syspl_code
SELECT
  syspl_code,
  syspl_sys_code,
  syspl_sht_desc,
  syspl_desc,
  syspl_ranking,
  syspl_wef,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY syspl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_post_levels') }}
ORDER BY syspl_code, valid_from
