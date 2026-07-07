-- source: stg_gin_marine_claims_bookings  pk: mcb_vessel_code
SELECT
  mcb_vessel_code,
  mcb_cmb_claim_no,
  mcb_serial_no,
  mcb_vessal_damage,
  mcb_nature_of_cargo,
  mcb_load_cap,
  mcb_cargo_weight,
  mcb_weather_cond,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mcb_vessel_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_claims_bookings') }}
ORDER BY mcb_vessel_code, valid_from
