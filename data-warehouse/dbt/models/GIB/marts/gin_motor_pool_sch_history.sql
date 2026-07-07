-- source: stg_gin_motor_pool_sch  pk: mpl_code
SELECT
  mpl_code,
  mpl_ipu_code,
  mpl_reg_no,
  mpl_make,
  mpl_cubic_capacity,
  mpl_yr_manft,
  mpl_carry_capacity,
  mpl_value,
  mpl_body_type,
  mpl_cover_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_pool_sch') }}
ORDER BY mpl_code, valid_from
