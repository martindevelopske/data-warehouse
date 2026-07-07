-- source: stg_gin_consultant_fee_setup  pk: cfs_code
SELECT
  cfs_code,
  cfs_trnt_code,
  cfs_cfs_rate,
  cfs_wef,
  cfs_wet,
  cfs_scl_code,
  cfs_act_code,
  cfs_tl_lvl_code,
  cfs_rate_desc,
  cfs_division_factor,
  cfs_rate_type,
  cfs_range_from,
  cfs_range_to,
  cfs_application_lvl,
  cfs_bind_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_consultant_fee_setup') }}
ORDER BY cfs_code, valid_from
