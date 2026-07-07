-- source: stg_hte_tqc_sys_roles_prcs_area  pk: rn_
SELECT
  rn_,
  srpra_code,
  srpra_grant_date,
  srpra_sprca_code,
  srpra_srprc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_sys_roles_prcs_area') }}
ORDER BY rn_, valid_from
