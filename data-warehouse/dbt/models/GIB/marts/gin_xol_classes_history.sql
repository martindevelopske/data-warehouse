-- source: stg_gin_xol_classes  pk: xolc_code
SELECT
  xolc_code,
  xolc_scl_code,
  xolc_xas_code,
  xolc_xta_code,
  xolc_min_limit,
  xolc_max_limit,
  xolc_gross_net_prem_inc,
  xolc_incurred_loss,
  xolc_rate,
  xolc_adj_rate,
  xolc_max_layer,
  xolc_xols_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_classes') }}
ORDER BY xolc_code, valid_from
