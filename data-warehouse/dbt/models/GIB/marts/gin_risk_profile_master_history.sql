-- source: stg_gin_risk_profile_master  pk: rprofm_code
SELECT
  rprofm_code,
  rprofm_scl_code,
  rprofm_prd_from,
  rprofm_prd_to,
  rprofm_gross_net,
  rprofm_cla_code,
  rprofm_date,
  rprofm_range_type,
  rprofd_rng_prof_id,
  rprofm_profile_type,
  rprofm_rei_code,
  rprofm_covt_code,
  rprofm_date_type,
  rprofm_exclude_fronting,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rprofm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_profile_master') }}
ORDER BY rprofm_code, valid_from
