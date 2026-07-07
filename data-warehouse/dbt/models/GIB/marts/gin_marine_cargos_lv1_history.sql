-- source: stg_gin_marine_cargos_lv1  pk: maca_code
SELECT
  maca_code,
  maca_conveyance,
  maca_period,
  maca_voyage,
  maca_cargo_desc,
  maca_rates,
  maca_premium,
  maca_sum_insured,
  maca_bottom_limit,
  maca_excess,
  maca_value_basis,
  maca_single_sending,
  maca_ipu_code,
  maca_per,
  maca_packaging,
  maca_conditions,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY maca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_cargos_lv1') }}
ORDER BY maca_code, valid_from
