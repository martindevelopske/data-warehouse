-- source: stg_gin_git_prev_clm  pk: gpc_code
SELECT
  gpc_code,
  gpc_year,
  gpc_no_veh,
  gpc_no_clms,
  gpc_fire_clm_cost,
  gpc_acc_dmg_cost,
  gpc_theft_clm_cost,
  gpc_os_fire_clm,
  gpc_os_acc_clm,
  gpc_os_theft,
  gpc_git_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_git_prev_clm') }}
ORDER BY gpc_code, valid_from
