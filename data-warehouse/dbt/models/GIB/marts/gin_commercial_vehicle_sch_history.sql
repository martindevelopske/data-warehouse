-- source: stg_gin_commercial_vehicle_sch  pk: cvs_code
SELECT
  cvs_code,
  cvs_ipu_code,
  cvs_reg_no,
  cvs_make,
  cvs_cubic_capacity,
  cvs_yr_manft,
  cvs_carry_capacity,
  cvs_value,
  cvs_itemno,
  cvs_qr_code,
  cvs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cvs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_commercial_vehicle_sch') }}
ORDER BY cvs_code, valid_from
