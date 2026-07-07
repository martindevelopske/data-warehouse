-- source: stg_gin_subcl_cover_ri_pool_rates  pk: scrpr_code
SELECT
  scrpr_code,
  scrpr_scl_code,
  scrpr_sclcovt_code,
  scrpr_rein_rate,
  scrpr_comm_rate,
  scrpr_comm_vat_rate,
  scrpr_wef,
  scrpr_wet,
  scrpr_covt_code,
  scrpr_pta_code,
  scrpr_rps_code,
  scrpr_max_limit,
  scrpr_division_factor,
  scrpr_rate_type,
  scrpr_pool_rate_divisor,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scrpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_cover_ri_pool_rates') }}
ORDER BY scrpr_code, valid_from
