-- source: stg_gin_conso_consultant_fee_setup  pk: ccfs_code
SELECT
  ccfs_code,
  ccfs_trnt_code,
  ccfs_ccfs_rate,
  ccfs_wef,
  ccfs_wet,
  ccfs_scl_code,
  ccfs_act_code,
  ccfs_bind_code,
  ccfs_rate_desc,
  ccfs_division_factor,
  ccfs_rate_type,
  ccfs_range_from,
  ccfs_range_to,
  ccfs_application_lvl,
  ccfs_gsp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ccfs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_conso_consultant_fee_setup') }}
ORDER BY ccfs_code, valid_from
