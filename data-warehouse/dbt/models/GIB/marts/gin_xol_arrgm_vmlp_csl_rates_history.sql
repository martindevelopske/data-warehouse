-- source: stg_gin_xol_arrgm_vmlp_csl_rates  pk: xolvr_code
SELECT
  xolvr_code,
  xolvr_xas_code,
  xolvr_xolvm_code,
  xolvr_xolcg_code,
  xolvr_csl_share,
  xolvr_csl_max_pct,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolvr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgm_vmlp_csl_rates') }}
ORDER BY xolvr_code, valid_from
