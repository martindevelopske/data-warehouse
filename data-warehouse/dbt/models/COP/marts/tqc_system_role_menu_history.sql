-- source: stg_tqc_system_role_menu  pk: srm_srl_code
SELECT
  srm_srl_code,
  srm_menu_code,
  srm_grant_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srm_srl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_role_menu') }}
ORDER BY srm_srl_code, valid_from
