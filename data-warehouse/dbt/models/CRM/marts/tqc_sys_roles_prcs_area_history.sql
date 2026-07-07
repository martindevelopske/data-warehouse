-- source: stg_tqc_sys_roles_prcs_area  pk: srpra_code
SELECT
  srpra_code,
  srpra_srprc_code,
  srpra_sprca_code,
  srpra_grant_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srpra_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_roles_prcs_area') }}
ORDER BY srpra_code, valid_from
