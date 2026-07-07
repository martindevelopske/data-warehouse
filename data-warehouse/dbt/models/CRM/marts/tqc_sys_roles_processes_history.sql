-- source: stg_tqc_sys_roles_processes  pk: srprc_code
SELECT
  srprc_code,
  srprc_srls_code,
  srprc_sprc_code,
  srprc_grant_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srprc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_roles_processes') }}
ORDER BY srprc_code, valid_from
