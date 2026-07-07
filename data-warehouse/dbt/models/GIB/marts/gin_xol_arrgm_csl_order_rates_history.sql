-- source: stg_gin_xol_arrgm_csl_order_rates  pk: xolco_code
SELECT
  xolco_code,
  xolco_xas_code,
  xolco_xolvm_code,
  xolco_xolor_code,
  xolco_xolcg_code,
  xolco_prem_rate,
  xolco_proft_comm_disc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolco_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgm_csl_order_rates') }}
ORDER BY xolco_code, valid_from
