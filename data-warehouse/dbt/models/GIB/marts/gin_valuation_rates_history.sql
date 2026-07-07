-- source: stg_gin_valuation_rates  pk: vr_code
SELECT
  vr_code,
  vr_spr_code,
  vr_rate_type,
  vr_amount,
  vr_wef,
  vr_wet,
  vr_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_valuation_rates') }}
ORDER BY vr_code, valid_from
