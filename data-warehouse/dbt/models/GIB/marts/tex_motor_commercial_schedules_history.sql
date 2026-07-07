-- source: stg_tex_motor_commercial_schedules  pk: tmcs_code
SELECT
  tmcs_code,
  tmcs_carry_capacity,
  tmcs_chasis_no,
  tmcs_colour,
  tmcs_cover_type,
  tmcs_cubic_capacity,
  tmcs_make,
  tmcs_model,
  tmcs_yr_manft,
  tmcs_yr_reg,
  tmcs_risk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tmcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_motor_commercial_schedules') }}
ORDER BY tmcs_code, valid_from
