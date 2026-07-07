-- source: stg_tex_motor_private_schedule  pk: mps_id
SELECT
  mps_id,
  mps_carry_capacity,
  mps_chasis_no,
  mps_colour,
  mps_cover_type,
  mps_cubic_capacity,
  mps_make,
  mps_model,
  mps_yr_manft,
  mps_yr_reg,
  mps_risk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mps_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_motor_private_schedule') }}
ORDER BY mps_id, valid_from
