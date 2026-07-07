-- source: stg_tqc_sys_posts  pk: spost_code
SELECT
  spost_code,
  spost_sys_code,
  spost_syspl_code,
  spost_parent_spost_code,
  spost_sht_desc,
  spost_desc,
  spost_remarks,
  spost_wef,
  spost_brn_code,
  spost_subdiv_osd_code,
  spost_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spost_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_posts') }}
ORDER BY spost_code, valid_from
